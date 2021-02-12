From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: fix cross-compilation
Date: Fri, 12 Feb 2021 06:01:03 +0000
Message-ID: <112857.c777994847@nixpkgs.nixlore.dev>
In-Reply-To: <112857@nixpkgs.nixlore.dev>
References: <112857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112857#issuecomment-777994847
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112857` at 00f550fc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- grub2_pvgrub_image
- grub2_xen <https://gist.github.com/89ce33098b56ae0df4321b4099906611>

  3 packages built:

- grub2 <https://gist.github.com/465118b7ae22c370d77a527e1b26b036> (grub2_full ,grub2_light)
- grub2_efi <https://gist.github.com/84c6a83ffb95f2db043a650436408b18>
- woeusb <https://gist.github.com/392f3ccc0edbe7265601d54ca970a319>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/grub/2.0x.nix:116:3:
```
    |
116 |   meta = with lib; {
    |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/grub/2.0x.nix:54:5:
```
   |
54 |     ./fix-bash-completion.patch
   |     ^
```
- warning: unused-argument

Unused argument: `unifont`.
Near pkgs/tools/misc/grub/2.0x.nix:2:62:
```
  |
2 | , gettext, ncurses, libusb-compat-0_1, freetype, qemu, lvm2, unifont, pkg-config
  |                                                              ^
```
