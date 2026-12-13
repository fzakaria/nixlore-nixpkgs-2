From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sydbox: pass every makeFlags element to make
Date: Sun, 13 Dec 2026 10:07:12 +0000
Message-ID: <601694.c7670271366@nixpkgs.nixlore.dev>
In-Reply-To: <601694@nixpkgs.nixlore.dev>
References: <601694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601694#issuecomment-7670271366
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601694`
Commit: [`76a89168ab5c3a7ccae9b077d4de22516240d451`](https://github.com/NixOS/nixpkgs/commit/76a89168ab5c3a7ccae9b077d4de22516240d451) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76a89168ab5c3a7ccae9b077d4de22516240d451..pull/601694/head))
Merge: [`88de3dc44874434f2f170efec16f5253a5f95165`](https://github.com/NixOS/nixpkgs/commit/88de3dc44874434f2f170efec16f5253a5f95165)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49094202797/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ahqg7bwb2m5bz8l77p147jkwfkjsaxz-sydbox-3.60.0 \
  /nix/store/3ncih6pkm8wnqj1i18ysch78n0r0badj-sydbox-3.60.0-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s72xfbf89gn65c8p6zpjhbxrypfnkann-sydbox-3.60.0-man \
  /nix/store/jqc4i0dcvdc53094av5f5q4ggpm7pggl-sydbox-3.60.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sydbox

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sydbox
