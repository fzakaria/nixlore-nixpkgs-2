From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meles: pass go test -skip as a single flag
Date: Sun, 13 Dec 2026 13:31:49 +0000
Message-ID: <601683.c7673208544@nixpkgs.nixlore.dev>
In-Reply-To: <601683@nixpkgs.nixlore.dev>
References: <601683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601683#issuecomment-7673208544
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601683`
Commit: [`2cd615064685fbacc0ab6d8011e555fe908f48a9`](https://github.com/NixOS/nixpkgs/commit/2cd615064685fbacc0ab6d8011e555fe908f48a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2cd615064685fbacc0ab6d8011e555fe908f48a9..pull/601683/head))
Merge: [`e25a87a076439293b01362ae3513300498f6b568`](https://github.com/NixOS/nixpkgs/commit/e25a87a076439293b01362ae3513300498f6b568)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49093369384/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cvgpwqpgq4wm4zxg5f5x78wf6m382c03-meles-0.5.0
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- meles
