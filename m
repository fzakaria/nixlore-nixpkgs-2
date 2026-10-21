From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlementine: 1.4.2 -> 1.6.0
Date: Wed, 21 Oct 2026 06:18:41 +0000
Message-ID: <570783.c6309474323@nixpkgs.nixlore.dev>
In-Reply-To: <570783@nixpkgs.nixlore.dev>
References: <570783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570783#issuecomment-6309474323
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021061841.PH_3IrzlmNkAvbtsAR8Vz2Uku_xXLMMR8f5pdpMtwL4@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570783`
Commit: [`beb8af8baae16a7267b195050849668bcaf019d3`](https://github.com/NixOS/nixpkgs/commit/beb8af8baae16a7267b195050849668bcaf019d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/beb8af8baae16a7267b195050849668bcaf019d3..pull/570783/head))
Merge: [`9376a8491ae56166f9667f24d8f58370d391a068`](https://github.com/NixOS/nixpkgs/commit/9376a8491ae56166f9667f24d8f58370d391a068)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39548918289/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0xdhpvrw3ig42z1xr9884986vkfz8lha-solarus-launcher-2.1.4 \
  /nix/store/iw41p0rajcdwia6shmwvkgr66yh77cfc-qlementine-1.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/djvhpdy76nz4n9r62843h1dbn06s8wha-qlementine-1.5.2 \
  /nix/store/90097r0dxfnbdz608bvla7xbgk5w9ixz-solarus-launcher-2.1.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ls3h72s6phbdjcqrqfzig47iijdlba2f-qlementine-1.5.2
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- solarus-quest-editor

  :white_check_mark: 2 packages built:

- qlementine
- solarus-launcher

---
### `aarch64-linux`

  :x: 1 package failed to build:

- solarus-quest-editor

  :white_check_mark: 2 packages built:

- qlementine
- solarus-launcher

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- qlementine
