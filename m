From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abbaye-des-morts, fltrator: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 14:56:59 +0000
Message-ID: <601785.c7674525008@nixpkgs.nixlore.dev>
In-Reply-To: <601785@nixpkgs.nixlore.dev>
References: <601785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601785#issuecomment-7674525008
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601785`
Commit: [`c2745ced0c1d40017dec6bf1582d62fcb44cd284`](https://github.com/NixOS/nixpkgs/commit/c2745ced0c1d40017dec6bf1582d62fcb44cd284) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2745ced0c1d40017dec6bf1582d62fcb44cd284..pull/601785/head))
Merge: [`48277683ccbc60e36da0eb46d8bd1089776bd653`](https://github.com/NixOS/nixpkgs/commit/48277683ccbc60e36da0eb46d8bd1089776bd653)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49123270168/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jnhh0phx98c9rm56zx0gy3dylc6mla85-abbaye-des-morts-2.0.5 \
  /nix/store/9vji3hz34yb8b0y1jq09dh0dnn62g46d-fltrator-2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z88ddsn4hp78lwnifgi3jfbhwq23iifm-fltrator-2.3 \
  /nix/store/1zs0f694sn0zjn583s82a5nm8hnid39n-abbaye-des-morts-2.0.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m1i58kxk90fmyny2ilfjjiq6iamm6d51-abbaye-des-morts-2.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fltrator
- abbaye-des-morts

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fltrator
- abbaye-des-morts

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- abbaye-des-morts
