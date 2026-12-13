From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] free5gc-n3iwf, free5gc-udr: pass go test -skip as a single flag
Date: Sun, 13 Dec 2026 09:37:33 +0000
Message-ID: <601680.c7669878542@nixpkgs.nixlore.dev>
In-Reply-To: <601680@nixpkgs.nixlore.dev>
References: <601680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601680#issuecomment-7669878542
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601680`
Commit: [`e2f38dac291dbcba966c562b7e34c4b252833477`](https://github.com/NixOS/nixpkgs/commit/e2f38dac291dbcba966c562b7e34c4b252833477) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2f38dac291dbcba966c562b7e34c4b252833477..pull/601680/head))
Merge: [`f54b1396617d78a3de417cbefa78032f36695c60`](https://github.com/NixOS/nixpkgs/commit/f54b1396617d78a3de417cbefa78032f36695c60)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49093251157/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j9yc7z5px8b390kjkwvzmhkilqg3g9hz-free5gc-n3iwf-1.3.6 \
  /nix/store/vb5bryj3bln2wl6m9f5d7fg8fiibmkrj-free5gc-udr-1.4.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vczrdnwb6rb1vjbimkzsjqg89g466lgx-free5gc-n3iwf-1.3.6 \
  /nix/store/6h8wb6ysjj1fq9vjwn73jza83gvfrbdk-free5gc-udr-1.4.5
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- free5gc-udr
- free5gc-n3iwf

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- free5gc-udr
- free5gc-n3iwf
