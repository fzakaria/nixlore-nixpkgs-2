From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: fix failing patch downloads.
Date: Tue, 17 Aug 2021 00:14:42 +0000
Message-ID: <134354.c899899518@nixpkgs.nixlore.dev>
In-Reply-To: <134354@nixpkgs.nixlore.dev>
References: <134354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134354#issuecomment-899899518
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134354` at 8759650d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- odpdown

  2 packages failed to build:

- libsForQt512.kwallet <https://gist.github.com/4f3f9872dc1c52c0dc3c204be444e155>
- libsForQt514.kwallet <https://gist.github.com/2be2aca8bd03c66ec41c0ca450f4632b>

  901 packages skipped due to time constraints:

- adapta-gtk-theme
- aerc
- afew
- ajour
- almanah
- alot (python39Packages.alot)
- amarok (amarok-kf5)
- angelfish
- astroid
- balsa
- ...

  12 packages built successfully:

- gpgme
- libblockdev
- libsForQt5.kwallet (libsForQt515.kwallet ,plasma5Packages.kwallet)
- libsForQt5.qgpgme (libsForQt515.qgpgme ,plasma5Packages.qgpgme)
- libsForQt512.qgpgme
- libsForQt514.qgpgme
- nasty
- python38Packages.gpgme
- python39Packages.dulwich
- python39Packages.gpgme
- sheesy-cli
- volume_key

  3 suggestions:

- warning: unused-argument

Unused argument: `file`.
Near pkgs/development/libraries/gpgme/default.nix:3:3:
```
  |
3 | , file, which, ncurses
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gpgme/default.nix:89:5:
```
   |
89 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/gpgme/default.nix:24:5:
```
   |
24 |     ./test_t-edit-sign.diff
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134354` at c7cf4945 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- odpdown
- thunderbird-bin-78

  2 packages failed to build:

- libsForQt512.kwallet <https://gist.github.com/528252d49e76a1a6a369b97029add2a2>
- libsForQt514.kwallet <https://gist.github.com/dac15a5b88ab7ee5511afd19fc009ef8>

  861 packages skipped due to time constraints:

- adapta-gtk-theme
- aerc
- afew
- ajour
- almanah
- alot (python39Packages.alot)
- astroid
- balsa
- breezy (python39Packages.breezy)
- bubblemail
- ...

  12 packages built successfully:

- gpgme
- libblockdev
- libsForQt5.kwallet (libsForQt515.kwallet ,plasma5Packages.kwallet)
- libsForQt5.qgpgme (libsForQt515.qgpgme ,plasma5Packages.qgpgme)
- libsForQt512.qgpgme
- libsForQt514.qgpgme
- nasty
- python38Packages.gpgme
- python39Packages.dulwich
- python39Packages.gpgme
- sheesy-cli
- volume_key

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gpgme/default.nix:99:5:
```
   |
99 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: unused-argument

Unused argument: `file`.
Near pkgs/development/libraries/gpgme/default.nix:3:3:
```
  |
3 | , file, which, ncurses
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
