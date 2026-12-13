From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logkeys, ricty: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 14:54:32 +0000
Message-ID: <601784.c7674487224@nixpkgs.nixlore.dev>
In-Reply-To: <601784@nixpkgs.nixlore.dev>
References: <601784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601784#issuecomment-7674487224
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601784`
Commit: [`ceae11564b4ba315c9022d84b85f088453d77d6b`](https://github.com/NixOS/nixpkgs/commit/ceae11564b4ba315c9022d84b85f088453d77d6b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ceae11564b4ba315c9022d84b85f088453d77d6b..pull/601784/head))
Merge: [`bc975c2e7835b282d2ccedac24730cb72103e29b`](https://github.com/NixOS/nixpkgs/commit/bc975c2e7835b282d2ccedac24730cb72103e29b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49123141845/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n2y8ninvpff5k0nylj6l5r74n7k7yfsv-ricty-4.1.1 \
  /nix/store/gbnmm5h4q3biimzigbf61g08j68a72bp-logkeys-2018-01-22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mpfn9fblckxyg4vir470pmywamvrlx2g-ricty-4.1.1 \
  /nix/store/sm39khp2bccaln6c77nzx2jzggr9l3xl-logkeys-2018-01-22
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rzxfdqx7hn74r7285qqjj3b49kvb025i-ricty-4.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- logkeys
- ricty

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- logkeys
- ricty

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ricty
