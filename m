From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderhub: pass every npmFlags element to npm prune
Date: Sun, 13 Dec 2026 13:42:56 +0000
Message-ID: <601695.c7673371897@nixpkgs.nixlore.dev>
In-Reply-To: <601695@nixpkgs.nixlore.dev>
References: <601695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601695#issuecomment-7673371897
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601695`
Commit: [`663bbaafc299983db1940e12efa614190753ea8c`](https://github.com/NixOS/nixpkgs/commit/663bbaafc299983db1940e12efa614190753ea8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/663bbaafc299983db1940e12efa614190753ea8c..pull/601695/head))
Merge: [`207835f69a0fe8973b3e7a79ebf74b9198e15211`](https://github.com/NixOS/nixpkgs/commit/207835f69a0fe8973b3e7a79ebf74b9198e15211)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49094318279/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6mz8vv75vd5g6cvyrxvphgancybqn93w-thunderhub-0.19.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gxg4arzz2mrbk62iyw29bbq743ifzpkz-thunderhub-0.19.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p2wawiq2k7avcsch533py2v4figl8pz4-thunderhub-0.19.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- thunderhub

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- thunderhub

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- thunderhub
