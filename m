From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbytesize: 2.5 -> 2.6
Date: Thu, 08 Jul 2021 07:01:18 +0000
Message-ID: <129608.c876184828@nixpkgs.nixlore.dev>
In-Reply-To: <129608@nixpkgs.nixlore.dev>
References: <129608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129608#issuecomment-876184828
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129608` at a2903ef8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  87 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- bubblemail
- calls
- cantata
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- ...

  3 packages built successfully:

- libblockdev
- libbytesize
- udisks (udisks2)

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libbytesize/default.nix:29:5:
```
   |
29 |     maintainers = with maintainers; [];
   |     ^
```
--------

Result of `nixpkgs-review pr 129608` at a2903ef8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- rabbitvcs <https://gist.github.com/b0641c1f1bfbea527bad40a7951722e9>

  72 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- bubblemail
- calls
- cantata
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-screensaver
- clementine
- ...

  10 packages built successfully:

- gnome-multi-writer
- gnome.gnome-disk-utility
- gvfs (gnome2.gvfs)
- libblockdev
- libbytesize
- psensor
- spaceFM
- udisks (udisks2)
- usermount
- vifm-full

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
