From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git subcommands display uncolored output in all terminals under xfce
Date: Mon, 01 Jun 2020 15:55:30 +0000
Message-ID: <89315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89315
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`git status`, `git pull` shows (red and green) colors, whereas `git diff`,`git show`,`git log` no longer do.
I first noticed this issue when I updated unstable to commit 3320a06049f
PS: This has nothing to do with `dircolors` or git's color configuration.

**To Reproduce**
Steps to reproduce the behavior:
1. open a terminal emulator. Tested with xterm, xfce-terminal and alacritty under xfce

**Expected behavior**
git diff/ git show have colored output, unless you have changed this in preferences

**Notify maintainers**
@peti @wmertens @globin 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.15, NixOS, 20.09pre227577.135073a87b7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.09pre227577.135073a87b7, nixpkgs-20.09pre218717.05f0934825c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89315
