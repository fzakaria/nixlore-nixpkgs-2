From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _3llo: use ruby 3.1
Date: Sat, 13 May 2023 23:25:59 +0000
Message-ID: <231751.rc1193051152@nixpkgs.nixlore.dev>
In-Reply-To: <231751.rc1193051026@nixpkgs.nixlore.dev>
References: <231751@nixpkgs.nixlore.dev> <231751.rc1193051026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231751#discussion_r1193051152
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/3llo/default.nix b/pkgs/tools/misc/3llo/default.nix
> @@ -1,8 +1,8 @@
> -{ lib, ruby_3_0, bundlerApp, fetchpatch }:
> +{ lib, ruby_3_1, bundlerApp }:
>  
>  bundlerApp {
>    pname = "3llo";
> -  ruby = ruby_3_0;
> +  ruby = ruby_3_1;

```
3llo v1.3.1 - Interactive CLI application for Trello


# Available board commands:

board list                - Show list of boards
board select <board_key>  - Select board
board add                 - Create a board

# Available card commands:

card list               - Show list of cards grouped by list
card list-mine          - Show list of my cards
card add                - Create a card
card show <key>         - Show card information
card move <key>         - Move card to a list
card self-assign <key>  - Self-assign a card
card assign <key>       - Assign a user to a card
card comments <key>     - Load recent comments of a card
card comment <key>      - Add a comment to a card
card archive <key>      - Archive a card
card add-label <key>    - Label a card

# Available checklist commands:

card add-checklist <card_key>            - Create a checklist on a card
card edit-checklist <checklist_key>      - Edit a checklist
card remove-checklist <checklist_key>    - Remove a checklist
card add-item <checklist_key>            - Add an item to a checklist
card edit-item <card_key> <item_key>     - Edit an item
card check-item <card_key> <item_key>    - Mark an item as complete
card uncheck-item <card_key> <item_key>  - Mark an item as incomplete
card remove-item <card_key> <item_key>   - Remove an item

# Available list commands:

list list                 - Show all lists
list add                  - Create a list
list cards <key>          - Show all cards in list
list archive-cards <key>  - Archive all cards in list

# Available label commands:

label list                - Show all labels
label add                 - Create a label
label edit <key>          - Edit a label
list remove <key>         - Remove a label

# Miscellaneous commands:

help  - Display this help message
exit  - Exit the program

"key" has not been configured. Please run "3llo --configure" to set up configuration.
