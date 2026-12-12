From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pi-acp: 0.0.35 -> 0.0.36
Date: Sat, 12 Dec 2026 23:56:06 +0000
Message-ID: <601597.c7662372866@nixpkgs.nixlore.dev>
In-Reply-To: <601597@nixpkgs.nixlore.dev>
References: <601597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601597#issuecomment-7662372866
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9836441`](https://github.com/Defelo/nixpkgs-review-gha/commit/98364414f134a272db65a6347e646c8afd1573ee))

Command: `nixpkgs-review pr 601597`
Commit: [`4116db8be71c6f1fd07727500da352d8dde7e993`](https://github.com/NixOS/nixpkgs/commit/4116db8be71c6f1fd07727500da352d8dde7e993) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4116db8be71c6f1fd07727500da352d8dde7e993..pull/601597/head))
Merge: [`a14827af28030fd346e1ec8131cefc2d26efe72a`](https://github.com/NixOS/nixpkgs/commit/a14827af28030fd346e1ec8131cefc2d26efe72a)

Triggered by @kleinbem (1173376)
Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/49042253306/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/85nr2050z0vnwx3ay48drkxhsm35wc40-pi-acp-0.0.36
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/zsaxq3jzp9hgpvp6jc2djcj97zhxcnzs-pi-acp-0.0.36
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/q56hxdkvhahcjayxbl20rd3wdxf1wib6-pi-acp-0.0.36
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- pi-acp

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- pi-acp

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- pi-acp
