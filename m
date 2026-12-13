From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sydbox: pass every makeFlags element to make
Date: Sun, 13 Dec 2026 09:51:51 +0000
Message-ID: <601694.c7670068631@nixpkgs.nixlore.dev>
In-Reply-To: <601694@nixpkgs.nixlore.dev>
References: <601694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601694#issuecomment-7670068631
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601694`
Commit: [`76a89168ab5c3a7ccae9b077d4de22516240d451`](https://github.com/NixOS/nixpkgs/commit/76a89168ab5c3a7ccae9b077d4de22516240d451) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76a89168ab5c3a7ccae9b077d4de22516240d451..pull/601694/head))
Merge: [`88de3dc44874434f2f170efec16f5253a5f95165`](https://github.com/NixOS/nixpkgs/commit/88de3dc44874434f2f170efec16f5253a5f95165)

Triggered by @hmenke (1903556)
Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/49093181739/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/9ahqg7bwb2m5bz8l77p147jkwfkjsaxz-sydbox-3.60.0 \
  /nix/store/3ncih6pkm8wnqj1i18ysch78n0r0badj-sydbox-3.60.0-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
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

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
