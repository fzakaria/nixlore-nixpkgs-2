From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] automysqlbackup, incron, musikcube: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 03:15:22 +0000
Message-ID: <601243.c7664992241@nixpkgs.nixlore.dev>
In-Reply-To: <601243@nixpkgs.nixlore.dev>
References: <601243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601243#issuecomment-7664992241
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601243`
Commit: [`a6cc5300ed9a6eb4f16b1f4e7dff5c213f2e5198`](https://github.com/NixOS/nixpkgs/commit/a6cc5300ed9a6eb4f16b1f4e7dff5c213f2e5198) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6cc5300ed9a6eb4f16b1f4e7dff5c213f2e5198..pull/601243/head))
Merge: [`b4fa5f44267f9f146b3d8b487cda1ab9b55d2606`](https://github.com/NixOS/nixpkgs/commit/b4fa5f44267f9f146b3d8b487cda1ab9b55d2606)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48972830387/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2ajicryqmsxqhd8igs6ynfm3aimfgb83-musikcube-3.0.5-dev \
  /nix/store/85q0vdcbajw1y4dm0dbnpiglb2hcmra2-musikcube-3.0.5 \
  /nix/store/pv7b9yl86rm224m35y287l1g5pfr2dc1-incron-0.5.12 \
  /nix/store/5ssps40nbjz6bvqbl8aib8m6xxk9lzp3-automysqlbackup-3.0.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nkmg882ppzrr7wx7mspbfrngjg6pcmyn-musikcube-3.0.5-dev \
  /nix/store/hzxyqk0jaz7hvyhgsz7sbhb00kzigi40-incron-0.5.12 \
  /nix/store/rff7sfrb4x3flm7q3cv78j318xwbz904-musikcube-3.0.5 \
  /nix/store/7lr0v8adckbgff7cy9pc0y8230kgqbsl-automysqlbackup-3.0.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/frirr705myaj6yw6raxrcw12gmrn9fbk-musikcube-3.0.5 \
  /nix/store/rfzwa8gb8b7b2g1nh0hfi1a08zj984bs-musikcube-3.0.5-dev
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- incron
- automysqlbackup
- musikcube

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- incron
- automysqlbackup
- musikcube

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- musikcube
