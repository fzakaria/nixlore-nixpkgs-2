From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: pass every makeFlags element to make
Date: Sun, 13 Dec 2026 13:36:01 +0000
Message-ID: <601692.c7673270523@nixpkgs.nixlore.dev>
In-Reply-To: <601692@nixpkgs.nixlore.dev>
References: <601692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601692#issuecomment-7673270523
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601692`
Commit: [`7d25f337babe455a2c9e809efa46ce2757df557a`](https://github.com/NixOS/nixpkgs/commit/7d25f337babe455a2c9e809efa46ce2757df557a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d25f337babe455a2c9e809efa46ce2757df557a..pull/601692/head))
Merge: [`72bf60f879ae8193d4ce913b01189ace56f915ad`](https://github.com/NixOS/nixpkgs/commit/72bf60f879ae8193d4ce913b01189ace56f915ad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49093963274/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qhmzzks8vbr35zwmykhr5r23sz2svkyy-aerc-0.22.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b4bdpzrj63xvvw4m4abiaxshx8vmjl2y-aerc-0.22.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aerc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aerc

---
### `aarch64-darwin` (sandbox = true)

  :grey_question: 1 package not supported on this runner:

- aerc
