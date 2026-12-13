From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buzz-cli: 0.5.28 -> 0.5.30
Date: Sun, 13 Dec 2026 00:30:13 +0000
Message-ID: <588470.c7662851509@nixpkgs.nixlore.dev>
In-Reply-To: <588470@nixpkgs.nixlore.dev>
References: <588470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588470#issuecomment-7662851509
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9836441`](https://github.com/Defelo/nixpkgs-review-gha/commit/98364414f134a272db65a6347e646c8afd1573ee))

Command: `nixpkgs-review pr 588470`
Commit: [`5fd0c7832ada9b2c0151d542ff6f71e09f51af39`](https://github.com/NixOS/nixpkgs/commit/5fd0c7832ada9b2c0151d542ff6f71e09f51af39) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5fd0c7832ada9b2c0151d542ff6f71e09f51af39..pull/588470/head))
Merge: [`a5244781dff99f565b8a97af3af70d679ee4697f`](https://github.com/NixOS/nixpkgs/commit/a5244781dff99f565b8a97af3af70d679ee4697f)

Triggered by @kleinbem (1173376)
Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/49044599800/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/rr4naglakqhpz3088fk34r27hcxhkfz9-buzz-cli-0.5.30
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/sfjyb64qvaf5jv96szcf9lmdngalr5li-buzz-cli-0.5.30
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/mq31651nms84m7c0l3pxc2xfl7zzij6w-buzz-cli-0.5.30
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- buzz-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- buzz-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- buzz-cli
