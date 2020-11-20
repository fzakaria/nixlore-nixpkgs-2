From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos:_release-combined:_only_build_the_amazon_?= =?utf-8?q?image_for_x86=5F64,aarch=E2=80=A6?=
Date: Fri, 20 Nov 2020 00:40:50 +0000
Message-ID: <104335.c730726625@nixpkgs.nixlore.dev>
In-Reply-To: <104335@nixpkgs.nixlore.dev>
References: <104335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104335#issuecomment-730726625
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[grahamc@Petunia:~/projects/github.com/NixOS/nixpkgs]$ nix-instantiate ./nixos/release-combined.nix -A nixos.amazonImage.x86_64-linux -A nixos.amazonImage.aarch64-linux
warning: unknown setting 'extra-sandbox-paths'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/p53j5clb2yq328wbnyhpwqh5h10n82yv-nixos-amazon-image-21.03pre56789.gfedcba-x86_64-linux.drv
/nix/store/r25r4di9nzv4i1vh8g0ay0ilxns8s39f-nixos-amazon-image-21.03pre56789.gfedcba-aarch64-linux.drv
```
