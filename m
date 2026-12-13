From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail: pass python packages to buildPythonPath
Date: Sun, 13 Dec 2026 09:51:13 +0000
Message-ID: <601697.c7670060431@nixpkgs.nixlore.dev>
In-Reply-To: <601697@nixpkgs.nixlore.dev>
References: <601697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601697#issuecomment-7670060431
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601697`
Commit: [`fae2645a7789cec8bcec0ca8d6ed01555a68638e`](https://github.com/NixOS/nixpkgs/commit/fae2645a7789cec8bcec0ca8d6ed01555a68638e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fae2645a7789cec8bcec0ca8d6ed01555a68638e..pull/601697/head))
Merge: [`8e2e017e56a0336dc68d16abc9dcf26fd9c2474a`](https://github.com/NixOS/nixpkgs/commit/8e2e017e56a0336dc68d16abc9dcf26fd9c2474a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49094559348/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6nv26i7jpm03kiwppm4xlpyv8hl55jyg-claws-mail-4.4.0 \
  /nix/store/hzcgzhb6jfssa03zbdmk4cr54wcav50a-claws-mail-4.4.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a0a30r5wdn9kn4aw1dsfgfflmcickh3j-claws-mail-4.4.0-dev \
  /nix/store/q47j0bxrqmkr0wgv61ra362a48xibnfi-claws-mail-4.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- claws-mail

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- claws-mail
