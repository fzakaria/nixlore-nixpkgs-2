From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopuz: 0.14.0 -> 1.2.1
Date: Mon, 23 Nov 2026 13:14:42 +0000
Message-ID: <590474.c7102260638@nixpkgs.nixlore.dev>
In-Reply-To: <590474@nixpkgs.nixlore.dev>
References: <590474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590474#issuecomment-7102260638
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123131442.mFFrK8LaLMk9ThVP8gdntOY_fiwggQTLvz5OY2w0s6E@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 590474`
Commit: [`16c81a743d8a46cd1ea0644547822f57ae2c75ae`](https://github.com/NixOS/nixpkgs/commit/16c81a743d8a46cd1ea0644547822f57ae2c75ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16c81a743d8a46cd1ea0644547822f57ae2c75ae..pull/590474/head))
Merge: [`069d662c66b69ed90fc1c2df032434d43f9ef350`](https://github.com/NixOS/nixpkgs/commit/069d662c66b69ed90fc1c2df032434d43f9ef350)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/45175986515/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/c2qn2jdw7jb0dc14cym0d88nfba1ajpw-nixpkgs-manual-26.11 \
  /nix/store/hqkjlyx8xk1wv0vmhndc4n91jj8n6mw1-kopuz-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/bjm8rsax82wrc38ks6l5gaw73443kgwc-kopuz-1.0.1 \
  /nix/store/a8q4rzlmwr0lzrr0fwdxq05rr5qgfbbz-nixpkgs-manual-26.11
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- kopuz
- nixpkgs-manual

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- kopuz
- nixpkgs-manual
