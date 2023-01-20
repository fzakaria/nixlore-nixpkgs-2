From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kitty_mod+j not working with fish shell integration
Date: Fri, 20 Jan 2023 13:04:56 +0000
Message-ID: <211771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211771
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tex @rvolosatovs @Luflosi could you please look into this [issue](https://github.com/kovidgoyal/kitty/issues/5906) and tell me, if really the nix package is at fault or maybe something else?


Describe the bug
I can define keybindings for ctrl+alt+j and ctrl+alt+k successfully with shell integration disabled. As soon as i enable shell integration (i am using fish shell) they no longer work. Other shortcuts like ctrl+alt+w, ctrl+alt+l etc. still work as expected.

To Reproduce
Steps to reproduce the behavior:

1. add the following to kitty.conf:kitty_mod ctrl+alt, map kitty_mod+j scroll_page_down, map kitty_mod+J scroll_end and shell_integration enabled.
2. restart kitty
3. ctrl+alt+j/J will no longer work

Environment details

Ctrl+Shift+F6 brings up the last command, not the debug info. `kitty --debug-config` does not work either.

Additional context
The problem can't be reproduced with kitty --config NONE as the shell integration is disabled by default.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211771
