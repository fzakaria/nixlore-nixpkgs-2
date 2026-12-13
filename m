From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] malt, tabby-agent, vivify: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 13:05:50 +0000
Message-ID: <601573.c7672772298@nixpkgs.nixlore.dev>
In-Reply-To: <601573@nixpkgs.nixlore.dev>
References: <601573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601573#issuecomment-7672772298
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601573`
Commit: [`1d37a9772d31d6cc905719605fb269cda3fdf5c0`](https://github.com/NixOS/nixpkgs/commit/1d37a9772d31d6cc905719605fb269cda3fdf5c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d37a9772d31d6cc905719605fb269cda3fdf5c0..pull/601573/head))
Merge: [`6daec2fa8ca2a74a707d3c691bad3c3b768ba3f5`](https://github.com/NixOS/nixpkgs/commit/6daec2fa8ca2a74a707d3c691bad3c3b768ba3f5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49041314867/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d15gdp1cr2vfbi0461ra6jb20rqlbh6p-vivify-0.15.0 \
  /nix/store/ry277052pcxc9fadm8n2avfs7fjg6gmx-tabby-agent-0.32.0 \
  /nix/store/xifn104z2mx0sgnq7p9bsnjs30psw45c-malt-1.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9v1zlz206izz5296sx97ma3bahq2qbx2-malt-1.4.1 \
  /nix/store/ayprkq8sk8shjz33s7yr7i0b9xd28d1b-vivify-0.15.0 \
  /nix/store/9wzsjp6w4l8vaf9k95mbb1s0lsnk4rrk-tabby-agent-0.32.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cs1fpk0zxkikgx84ipg191yvsp7pdbqw-tabby-agent-0.32.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- malt
- vivify
- tabby-agent

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- malt
- vivify
- tabby-agent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tabby-agent
