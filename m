From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libsForQt5.quazip: 0.9.1 -> 1.1
Date: Sun, 02 May 2021 04:20:39 +0000
Message-ID: <121463.c830737509@nixpkgs.nixlore.dev>
In-Reply-To: <121463@nixpkgs.nixlore.dev>
References: <121463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121463#issuecomment-830737509
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121463` at beca3d2c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- ideamaker
- screencloud

  2 packages skipped due to time constraints:

- gmic-qt-krita
- krita

  8 packages built successfully:

- keepassxc
- libsForQt5.quazip (libsForQt515.quazip ,plasma5Packages.quazip)
- libsForQt512.quazip
- libsForQt514.quazip
- nomacs
- openboard
- qmapshack
- teamspeak_client

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/gis/qmapshack/default.nix:24:5:
```
   |
24 |     "${src}/FindPROJ4.patch"
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/quazip/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 121463` at beca3d2c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- screencloud

  2 packages skipped due to time constraints:

- gmic-qt-krita
- krita

  7 packages built successfully:

- keepassxc
- libsForQt5.quazip (libsForQt515.quazip ,plasma5Packages.quazip)
- libsForQt512.quazip
- libsForQt514.quazip
- nomacs
- openboard
- qmapshack
