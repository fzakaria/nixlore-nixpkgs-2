From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-quick-stats, libcoap, vimv: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 09:21:08 +0000
Message-ID: <601301.c7669662185@nixpkgs.nixlore.dev>
In-Reply-To: <601301@nixpkgs.nixlore.dev>
References: <601301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601301#issuecomment-7669662185
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601301`
Commit: [`bf6f4ecbd9001b48e0f5000429874d7d546c756b`](https://github.com/NixOS/nixpkgs/commit/bf6f4ecbd9001b48e0f5000429874d7d546c756b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf6f4ecbd9001b48e0f5000429874d7d546c756b..pull/601301/head))
Merge: [`6602d37faa95a96077bbe027f98b79de011c0ff6`](https://github.com/NixOS/nixpkgs/commit/6602d37faa95a96077bbe027f98b79de011c0ff6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48981236208/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z5i3wc1lwxsw64m91d00799a0nv8nn8i-git-quick-stats-2.11.0 \
  /nix/store/q8h3davgmyz0zh52z4y9hdaq4hmq312l-libcoap-4.3.5b \
  /nix/store/68gf54c36jh6d459nrv1vg0kzhkjb69p-ossia-score-3.9.0 \
  /nix/store/rzgcyvki4rahg9dllcqmp2ii0y9fj41j-vimv-0-unstable-2019-10-31
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cqxdmxkwiqkbxwf3gc743v33zr1xjpgp-libcoap-4.3.5b \
  /nix/store/f9gblj5x1jnqkmv6fq1ig6y6a6hkhn28-ossia-score-3.9.0 \
  /nix/store/3048vy7wp9g2zs5wmdpj5kh59kzp30ma-vimv-0-unstable-2019-10-31 \
  /nix/store/yjrp7fhginblyf4a2kd2hn3j3hyindqb-git-quick-stats-2.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/939j8dybxriwgk7zl2pxpcwf8hrj9rqw-libcoap-4.3.5b \
  /nix/store/6a45v5azyf5q36n2g6km8cpmy828sj4h-git-quick-stats-2.11.0 \
  /nix/store/9d3mm07v555rsgza73vpz0rylzdpfigh-vimv-0-unstable-2019-10-31
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- libcoap
- vimv
- git-quick-stats
- ossia-score

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- libcoap
- vimv
- git-quick-stats
- ossia-score

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- git-quick-stats
- libcoap
- vimv
