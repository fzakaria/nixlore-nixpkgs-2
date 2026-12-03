From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquid-dsp: 1.8.3 -> 1.8.4
Date: Thu, 03 Dec 2026 00:57:01 +0000
Message-ID: <596677.c7363777603@nixpkgs.nixlore.dev>
In-Reply-To: <596677@nixpkgs.nixlore.dev>
References: <596677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596677#issuecomment-7363777603
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203005701.KQwIrRoDFwWoTB5uDrX0XBfQWXBWgiVh4WLqcrTChNM@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6c44435`](https://github.com/Defelo/nixpkgs-review-gha/commit/6c44435108bc2248e80d85effc2071e00292c861))

Command: `nixpkgs-review pr 596677`
Commit: [`0eb976d29739d2c5436d640dae23b19acd56fa65`](https://github.com/NixOS/nixpkgs/commit/0eb976d29739d2c5436d640dae23b19acd56fa65) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0eb976d29739d2c5436d640dae23b19acd56fa65..pull/596677/head))
Merge: [`e66f97ed2b76c6b51c0d39951e7d051e293969fc`](https://github.com/NixOS/nixpkgs/commit/e66f97ed2b76c6b51c0d39951e7d051e293969fc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47004197210/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8pyrwkrkyywbsp3wcg3h95dgbfpxs84-liquid-dsp-1.8.4
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- cubicsdr
- fm-tune
- inspectrum

  :white_check_mark: 1 package built:

- liquid-dsp
