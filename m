From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: fix cross-compilation
Date: Fri, 12 Feb 2021 06:03:06 +0000
Message-ID: <112857.c777995656@nixpkgs.nixlore.dev>
In-Reply-To: <112857@nixpkgs.nixlore.dev>
References: <112857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112857#issuecomment-777995656
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112857` at 00f550fc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixosTest-test

  6 packages built:

- grub2 <https://gist.github.com/3f219b0cffe3918e0f94ca6430e4c9da> (grub2_full ,grub2_light)
- grub2_efi <https://gist.github.com/e0c8c6238f466ece4e26437fdc2c2351>
- grub2_pvgrub_image
- grub2_xen <https://gist.github.com/7d944517b29d3bcf08ecddc252a85932>
- os-prober <https://gist.github.com/bb1bf6fe16a7a96b31fef8617839e2df>
- woeusb <https://gist.github.com/7d51ced7627c62739451796e6f36c88c>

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
