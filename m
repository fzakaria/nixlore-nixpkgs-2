From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsel: 2020-05-27 -> 1.2.1, add mainProgram, maintainer
Date: Tue, 10 Oct 2023 17:04:25 +0000
Message-ID: <260215.c1755883639@nixpkgs.nixlore.dev>
In-Reply-To: <260215@nixpkgs.nixlore.dev>
References: <260215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260215#issuecomment-1755883639
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg somehow crashed while eval-ing due to
```
error: cannot connect to socket at '/nix/var/nix/gc-socket/socket': No such file or directory
```
Oh well /shrug

retrying...
@ofborg eval

---

Result of `nixpkgs-review pr 260215` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.pygame-gui
- python310Packages.pygame-gui.dist
- python311Packages.pygame-gui
- python311Packages.pygame-gui.dist

  14 packages built:

- cht-sh
- clipmenu
- discordo
- imgurbash2
- keepass
- offpunk
- offpunk.dist
- pws
- rofi-emoji
- rofimoji
- rofimoji.dist
- vscode-extensions.ms-vsliveshare.vsliveshare
- xsel
- yank

---
`python310Packages.pygame-gui` and `python311Packages.pygame-gui` have been failing since like ever and thus unrelated to this change :eyes:

See
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python310Packages.pygame-gui.x86_64-linux/all
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python311Packages.pygame-gui.x86_64-linux/all
