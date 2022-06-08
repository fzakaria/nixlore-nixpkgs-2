From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Wed, 08 Jun 2022 21:35:41 +0000
Message-ID: <176152.c1150438216@nixpkgs.nixlore.dev>
In-Reply-To: <176152@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#issuecomment-1150438216
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm I'm trying to build `gcc` and on staging I'm getting

```
nix-build --check -A gcc 2>&1 |tail
  /nix/store/wjbv1k6yigmb280wrvc1gkv8cnrsacij-glibc-2.34.tar.xz
  /nix/store/wp9v6jcv4vdxp8vwrfsb3q6qfalf2n5l-libunistring-1.0.tar.gz
  /nix/store/x4jhvxj104vdciivf1zvijncyd4rd3dp-mpc-1.2.1.tar.gz
  /nix/store/x9v0hmr76dm68pijzldzxks01iqzag1z-isl-0.20.tar.xz
  /nix/store/y3yiminrckvhf35fh9q42vjwi0npznji-acl-2.3.1.tar.gz
  /nix/store/ycj1q918l6852kndr75rlwmw43k5ybys-texinfo-6.8.tar.xz
  /nix/store/z1wfvm57izp9mdx3svdm8ayvw9f24bsr-bash51-002
  /nix/store/z4amhpapl83iwjxkq9p9lylkh0ffyq1d-bash51-013
  /nix/store/zpa3bjjp3awz7db16dl58cwi7b4jrl26-python-setup-hook.sh
error: some outputs of '/nix/store/s6sz5wka3cqgmbgkrvaw5pm72hik3d6h-gcc-wrapper-11.3.0.drv' are not valid, so checking is not possible
```
