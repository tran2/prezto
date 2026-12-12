# create-unique-notes.sh
#
# Creates a new Obsidian quick note with a date prefix, then opens it.
#
# Note name format: "YYYY.MM.DD.Dd <title>.md"
#   e.g. "2026.03.25.We meeting notes.md"
#
# The note goes in the "001 Quick Notes" folder and uses the
# "journal template" template.
#
# Requirements:
#   - The `obsidian` CLI must be installed and on your PATH.
#   - Obsidian must have a "001 Quick Notes" folder and a "journal template".
#
# Usage:
#   ./tools/create-unique-notes.sh
#
# Or source it and call the function with a title:
#   source tools/create-unique-notes.sh
#   createUniqueNewNote meeting notes
#
# Note: when you run the script directly, no title is passed, so the
# note name is only the date prefix.

createUniqueNewNote() {
  local title="$*"
  # Generate your YYYY.MM.DD.dd format (e.g., 2026.03.25.We)
  local date_prefix=$(date +"%Y.%m.%d.%a" | sed 's/\([A-Z][a-z]\).*/\1/')
  # add a .md because obsidian will truncate the .md part so if we have a.b.c c will be truncated if
  # we don't add .md
  local full_title="${date_prefix} ${title}.md"

  echo "${full_title}"

  obsidian create path="001 Quick Notes" name="${full_title}" template="journal template" open
}

createUniqueNewNote "$@"
