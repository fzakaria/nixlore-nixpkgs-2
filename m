From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[20.09]_nixos:_release-combined:_only_build_the?= =?utf-8?q?_amazon_image_for_x86=5F64,aarch=E2=80=A6?=
Date: Fri, 20 Nov 2020 00:41:31 +0000
Message-ID: <104336.c730726926@nixpkgs.nixlore.dev>
In-Reply-To: <104336@nixpkgs.nixlore.dev>
References: <104336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104336#issuecomment-730726926
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[grahamc@Petunia:~/projects/github.com/NixOS/nixpkgs]$ nix-instantiate ./nixos/release-combined.nix -A nixos.amazonImage.x86_64-linux -A nixos.amazonImage.aarch64-linux
warning: unknown setting 'extra-sandbox-paths'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/jzxwj5qj2wwq392az6l5gw4yv2n8pjcw-nixos-amazon-image-20.09beta-185971.gfedcba-x86_64-linux.drv
/nix/store/pwd1rhlaixkq00zixpirl4551xi3rlb8-nixos-amazon-image-20.09beta-185971.gfedcba-aarch64-linux.drv
```
