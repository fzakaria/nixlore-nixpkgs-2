From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: fix darwin-aarch64 build
Date: Fri, 13 Aug 2021 06:18:36 +0000
Message-ID: <133669.c898219758@nixpkgs.nixlore.dev>
In-Reply-To: <133669@nixpkgs.nixlore.dev>
References: <133669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133669#issuecomment-898219758
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133669` at d5d5bed9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages skipped due to time constraints:

- pinentry
- pinentry-curses
- pinentry-emacs
- pinentry-gnome
- pinentry-gtk2

  7 packages built successfully:

- blackbox
- nixos-install-tools
- passExtensions.pass-tomb
- pinentry-qt
- python38Packages.trezor_agent
- trezor_agent (python39Packages.trezor_agent)
- tomb

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/pinentry/default.nix:64:5:
```
   |
64 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/pinentry/default.nix:62:5:
```
   |
62 |     ./autoconf-ar.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 133669` at d5d5bed9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages skipped due to time constraints:

- pinentry
- pinentry-curses
- pinentry-emacs
- pinentry-gnome
- pinentry-gtk2

  8 packages built successfully:

- blackbox
- kwalletcli
- nixos-install-tools
- passExtensions.pass-tomb
- pinentry-qt
- python38Packages.trezor_agent
- trezor_agent (python39Packages.trezor_agent)
- tomb

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/pinentry/default.nix:64:5:
```
   |
64 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/pinentry/default.nix:62:5:
```
   |
62 |     ./autoconf-ar.patch
   |     ^
```
