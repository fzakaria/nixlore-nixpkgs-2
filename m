From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-cachalot: pass pytest -o options as single arguments
Date: Sun, 13 Dec 2026 13:21:41 +0000
Message-ID: <601675.c7673059209@nixpkgs.nixlore.dev>
In-Reply-To: <601675@nixpkgs.nixlore.dev>
References: <601675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601675#issuecomment-7673059209
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601675`
Commit: [`bbb453b2a70163fe77cac8a4b9d01bf5538e2446`](https://github.com/NixOS/nixpkgs/commit/bbb453b2a70163fe77cac8a4b9d01bf5538e2446) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbb453b2a70163fe77cac8a4b9d01bf5538e2446..pull/601675/head))
Merge: [`b5164d99a37a623e6797d997a0ebbd73a8dd3754`](https://github.com/NixOS/nixpkgs/commit/b5164d99a37a623e6797d997a0ebbd73a8dd3754)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49092998968/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w0kg0qq4w0nlgz9w4v81ad7a6f1ampgz-python3.13-django-cachalot-2.9.1-dist \
  /nix/store/sbi3105si06pxszq2qa3gyxnrcakd1r0-paperless-ngx-3.5.1 \
  /nix/store/jy6nhcbpdy3cblf5xdf1x2qjcjmbcpxh-python3.13-django-cachalot-2.9.1 \
  /nix/store/63wlwk614xarsh3lwvgc5005x57aaqav-paperless-ngx-3.5.1-dist \
  /nix/store/wm5qi9g7snzq0781srgpjf0zajjwl41p-python3.14-django-cachalot-2.9.1-dist \
  /nix/store/6wrxy4y37963ip5dp61xxiq3hjlr6lis-python3.14-django-cachalot-2.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pfkmrhm7v7c9vqng8s6fhfmdsl6c2zvi-python3.13-django-cachalot-2.9.1-dist \
  /nix/store/z51dhh8ddfds1d6jnr98q5mlawp75cas-paperless-ngx-3.5.1 \
  /nix/store/ni5nn78i5h88mqq174y9hj0bnbj7hm6c-paperless-ngx-3.5.1-dist \
  /nix/store/zx850ghzakak9df0wa08l7wbdb5zavgi-python3.14-django-cachalot-2.9.1-dist \
  /nix/store/j17m8b0pl2snpyrw6kl3ci1qkv3hmf00-python3.13-django-cachalot-2.9.1 \
  /nix/store/7j7zzc8q1s83vma8fkl22fp0gi721wwc-python3.14-django-cachalot-2.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n6c7bqc5dyrwvpd8pzrygyn6qi3iwa3l-paperless-ngx-3.5.1 \
  /nix/store/pa911157sna57vyig6asw2h1x3cakx6f-python3.14-django-cachalot-2.9.1 \
  /nix/store/6ab2zkq8b1pfx09r01i3p9brjbpl3jq7-python3.14-django-cachalot-2.9.1-dist \
  /nix/store/k3945zlnw8rkjpb9y6i7qzk1njkf2vzx-paperless-ngx-3.5.1-dist \
  /nix/store/0m11n9khdcf6gg2730fsdc329pwpvzxq-python3.13-django-cachalot-2.9.1 \
  /nix/store/370lmd8544m5np46255dwin5danwn4si-python3.13-django-cachalot-2.9.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.django-cachalot
- python314Packages.django-cachalot
- paperless-ngx

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.django-cachalot
- python314Packages.django-cachalot
- paperless-ngx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- paperless-ngx
- python313Packages.django-cachalot
- python314Packages.django-cachalot
