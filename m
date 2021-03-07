From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: 2.0.4 -> 2.0.6-rc1
Date: Sun, 07 Mar 2021 04:51:19 +0000
Message-ID: <115310.c792209232@nixpkgs.nixlore.dev>
In-Reply-To: <115310@nixpkgs.nixlore.dev>
References: <115310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115310#issuecomment-792209232
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115310` at ad51fef9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- grub2_pvgrub_image <https://gist.github.com/26fcaa61ae3599c1ea9360f6b7b66122>
- grub2_xen <https://gist.github.com/600ecccff5301ee48c297168b367644b>

  3 packages built:

- grub2 <https://gist.github.com/4c9a4138ba15c3aba76bf2959057ac08> (grub2_full ,grub2_light)
- grub2_efi <https://gist.github.com/1048182d27f5a424fb1ac86b858f6f1b>
- woeusb <https://gist.github.com/3031cc9bffff7c1fe2448000c69025e3>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/grub/2.0x.nix:137:3:
```
    |
137 |   meta = with lib; {
    |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/grub/2.0x.nix:57:5:
```
   |
57 |     ./fix-bash-completion.patch
   |     ^
```
