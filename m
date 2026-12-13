From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitops: pass every checkFlags element to go test
Date: Sun, 13 Dec 2026 13:37:54 +0000
Message-ID: <601693.c7673298209@nixpkgs.nixlore.dev>
In-Reply-To: <601693@nixpkgs.nixlore.dev>
References: <601693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601693#issuecomment-7673298209
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601693`
Commit: [`7df8b4f7bed9fe2c63e73ff716ade844bdc473c4`](https://github.com/NixOS/nixpkgs/commit/7df8b4f7bed9fe2c63e73ff716ade844bdc473c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7df8b4f7bed9fe2c63e73ff716ade844bdc473c4..pull/601693/head))
Merge: [`c895003d967d564f946581b6f9e2976f6dd66164`](https://github.com/NixOS/nixpkgs/commit/c895003d967d564f946581b6f9e2976f6dd66164)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49094086095/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vdv8r2z4h00flicr3vzcd48j4wqx4aq0-kitops-1.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cgdi984hx57laayzy9gbyz9cggysdsh7-kitops-1.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kitops

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kitops

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kitops
