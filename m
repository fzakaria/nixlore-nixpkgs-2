From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fonttosfnt: 1.2.1 -> 1.2.2
Date: Tue, 15 Jun 2021 03:56:13 +0000
Message-ID: <126906.c861149232@nixpkgs.nixlore.dev>
In-Reply-To: <126906@nixpkgs.nixlore.dev>
References: <126906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126906#issuecomment-861149232
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126906` at f4eb839c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- woeusb

  2 packages failed to build:

- grub2_pvgrub_image <https://gist.github.com/02bb6b6a9302d4e34bd15062485539da>
- grub2_xen <https://gist.github.com/13bec72d6867efdd7575200fbec9501e>

  10 packages built successfully:

- cherry
- creep
- efont-unicode
- envypn-font
- grub2 (grub2_full ,grub2_light)
- grub2_efi
- siji
- ucs-fonts
- unifont
- xorg.fonttosfnt

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126906` at f4eb839c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages built successfully:

- cherry
- clearlyU
- creep
- efont-unicode
- envypn-font
- gohufont
- grub2 (grub2_full ,grub2_light)
- grub2_efi
- grub2_pvgrub_image
- grub2_xen
- os-prober
- siji
- terminus_font
- tests.trivial
- tewi-font
- ucs-fonts
- uni-vga
- unifont
- uw-ttyp0
- woeusb
- xorg.fonttosfnt

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:583:5:
```
    |
583 |     meta.platforms = lib.platforms.unix;
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:583:5:
```
    |
583 |     meta.platforms = lib.platforms.unix;
    |     ^
```
