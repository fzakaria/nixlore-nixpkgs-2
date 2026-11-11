From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawterm: 0-unstable-2026-10-12 -> 0-unstable-2026-12-04
Date: Wed, 11 Nov 2026 12:40:25 +0000
Message-ID: <585909.c6796071028@nixpkgs.nixlore.dev>
In-Reply-To: <585909@nixpkgs.nixlore.dev>
References: <585909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585909#issuecomment-6796071028
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111124025.AN6wIT8HQAzv4R4v2TNkBbBOWRBq6yRMM6EE1wUIx7c@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585909`
Commit: [`e8ccd22e8fa398beba6aa050205e31208978195e`](https://github.com/NixOS/nixpkgs/commit/e8ccd22e8fa398beba6aa050205e31208978195e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e8ccd22e8fa398beba6aa050205e31208978195e..pull/585909/head))
Merge: [`3939db13f8d0f97d0a1c5d1cf692b1736e05b0aa`](https://github.com/NixOS/nixpkgs/commit/3939db13f8d0f97d0a1c5d1cf692b1736e05b0aa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43021776719/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6x1zrl88ssc616cvaqipq9nksghlgbpv-drawterm-0-unstable-2026-11-01 \
  /nix/store/glrk1ddzz3fpi4jj5x0gsvp84g7c3zga-drawterm-0-unstable-2026-11-01
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wrhf5d28zv9lavvzc3xyi8hkack5s7c0-drawterm-0-unstable-2026-11-01 \
  /nix/store/kmddf5l2y90785m6ad2pcajpyg04m20b-drawterm-0-unstable-2026-11-01
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hkmm1jn79rpg2d2h6ha7bmy2jkzwjarb-drawterm-0-unstable-2026-11-01
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- drawterm
- drawterm-wayland

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- drawterm
- drawterm-wayland

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- drawterm
