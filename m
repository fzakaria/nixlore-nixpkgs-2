From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxmlb: 0.2.1 -> 0.3.0
Date: Sun, 14 Mar 2021 10:27:32 +0000
Message-ID: <116297.c798882901@nixpkgs.nixlore.dev>
In-Reply-To: <116297@nixpkgs.nixlore.dev>
References: <116297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116297#issuecomment-798882901
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116297` at 55d9cecb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  1 package skipped due to time constraints:

- gnome3.gnome-software

  4 packages built successfully:

- fwupd <https://gist.github.com/2a11b7896d1a44342e2726f67a88f10a>
- gnome-firmware-updater <https://gist.github.com/187be426365d2f316fa423b781f0e023>
- libsForQt5.discover <https://gist.github.com/f2ab987b2efced963df662b5dbdbb72a> (libsForQt515.discover ,plasma5Packages.discover)
- libxmlb <https://gist.github.com/16a16e22b552f16be939041605b50099>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/libxmlb/default.nix:30:5:
```
   |
30 |     ./installed-tests-path.patch
   |     ^
```
