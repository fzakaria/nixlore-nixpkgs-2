From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cups-brother-hll2340dw, gsmartcontrol, mcrypt: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 14:38:35 +0000
Message-ID: <601771.c7674243872@nixpkgs.nixlore.dev>
In-Reply-To: <601771@nixpkgs.nixlore.dev>
References: <601771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601771#issuecomment-7674243872
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601771`
Commit: [`7eab18d62546f26f92f087f62f918477b932b1ef`](https://github.com/NixOS/nixpkgs/commit/7eab18d62546f26f92f087f62f918477b932b1ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7eab18d62546f26f92f087f62f918477b932b1ef..pull/601771/head))
Merge: [`a6aafd266471110f3427f95cd3eca25e5601d922`](https://github.com/NixOS/nixpkgs/commit/a6aafd266471110f3427f95cd3eca25e5601d922)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49122213139/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5fp6v3cf4wpawr3b0ljx19mj3v3xxq24-mcrypt-2.6.8 \
  /nix/store/xhl7vbdwncsjygfrhyyci3lnxci6wnb1-gsmartcontrol-2.0.2 \
  /nix/store/61jjzprmmcz0i512llcn0ck8hml4111f-cups-brother-hll2340dw-3.2.0-1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d9jcby4y3ifjxk3kzsc1j2mbzmf36v1f-mcrypt-2.6.8 \
  /nix/store/gwbklygwl092w5zz6s4fxhvz55qq5w1m-gsmartcontrol-2.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ffbcm4a8zzwhqjx5ga526a8z0rrmz2ix-mcrypt-2.6.8
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mcrypt
- cups-brother-hll2340dw
- gsmartcontrol

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mcrypt
- gsmartcontrol

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mcrypt
