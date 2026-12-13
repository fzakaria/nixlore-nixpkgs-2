From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hwinfo, lsyncd, volumeicon: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 12:58:15 +0000
Message-ID: <601570.c7672621206@nixpkgs.nixlore.dev>
In-Reply-To: <601570@nixpkgs.nixlore.dev>
References: <601570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601570#issuecomment-7672621206
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601570`
Commit: [`0ad48980ee5a93792cbe29b52e10288d41df7f24`](https://github.com/NixOS/nixpkgs/commit/0ad48980ee5a93792cbe29b52e10288d41df7f24) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ad48980ee5a93792cbe29b52e10288d41df7f24..pull/601570/head))
Merge: [`6ca9813bfadffa4059ee536f8c6594822938c372`](https://github.com/NixOS/nixpkgs/commit/6ca9813bfadffa4059ee536f8c6594822938c372)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49041198825/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/glvysfcjamz87k3zm2ih0b4sxbh2fpaj-lsyncd-2.3.1 \
  /nix/store/qrxgmkrbiwhf514wj659m9s3r2iav4gy-hwinfo-26.0-lib \
  /nix/store/f431ngzym5bwqqdzni1vx5lvijk64b8y-nixos-facter-0.4.4 \
  /nix/store/9fb75m2pwmnv2fm6qy75m42ndnc85val-hwinfo-26.0 \
  /nix/store/58jf7aa58nridnc9p8ijm1qwhpjdqlpl-hw-probe-1.6.6 \
  /nix/store/lx66yyh13z8vqzlg7mscmvnnfpz3mybv-volumeicon-0.5.1 \
  /nix/store/il8yc1kyr3j254a896b7kgls1awp2xka-hwinfo-26.0-dev \
  /nix/store/0y0pjdq11h5g0hay1fja7hwsxydhgdy6-hwinfo-26.0-bin
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v4sycxyhkfj0fpgrs8cchvr3ahmyg6xv-lsyncd-2.3.1 \
  /nix/store/n1wlmg3ibqz133bgas6dc25534bk8b1x-volumeicon-0.5.1 \
  /nix/store/7f3lc2h5sjnj4dfwhxjj8nlmlzzhky1c-hwinfo-26.0-bin \
  /nix/store/3if40qyys58lx12248azvdv34maagdbv-hwinfo-26.0 \
  /nix/store/mcvflmkghz8wxxp1q2v8s4vbdvz82v7a-hw-probe-1.6.6 \
  /nix/store/bj0hy60zirvkc7g412hb83xgfwkbipmn-nixos-facter-0.4.4 \
  /nix/store/m7psgd8im12hlz5d7s4xkdqzlbnpr6in-hwinfo-26.0-dev \
  /nix/store/lx3ymmsn821w8viw27s01d8fk61bwa06-hwinfo-26.0-lib
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/73i8ynjwdnpq7q31fsfrygwn6070860x-lsyncd-2.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- lsyncd
- hwinfo
- nixos-facter
- hw-probe
- volumeicon

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- hwinfo
- lsyncd
- nixos-facter
- hw-probe
- volumeicon

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lsyncd
