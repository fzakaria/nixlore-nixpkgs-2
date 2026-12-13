From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.3.10 -> 0.4.2
Date: Sun, 13 Dec 2026 13:46:30 +0000
Message-ID: <601633.c7673424186@nixpkgs.nixlore.dev>
In-Reply-To: <601633@nixpkgs.nixlore.dev>
References: <601633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601633#issuecomment-7673424186
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601633`
Commit: [`4e33156d46ec9bb57c7c38c33bed6bd76ad83c73`](https://github.com/NixOS/nixpkgs/commit/4e33156d46ec9bb57c7c38c33bed6bd76ad83c73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e33156d46ec9bb57c7c38c33bed6bd76ad83c73..pull/601633/head))
Merge: [`de309c1c83f12536f31a5085a69e0e6f6a254aba`](https://github.com/NixOS/nixpkgs/commit/de309c1c83f12536f31a5085a69e0e6f6a254aba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49057362847/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6nbmzbgfy0jyzl3xxrd04bprq747wlb9-rumdl-0.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a31jzv8islzrxvqxyz057fg6122lj1km-rumdl-0.4.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/89wm2cbc7wmrz8m9q1jcbb2kz89c9klm-rumdl-0.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rumdl
