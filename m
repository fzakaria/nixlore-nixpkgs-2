From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lomiri.lomiri-session, uade: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 14:45:39 +0000
Message-ID: <601781.c7674352053@nixpkgs.nixlore.dev>
In-Reply-To: <601781@nixpkgs.nixlore.dev>
References: <601781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601781#issuecomment-7674352053
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601781`
Commit: [`e840eb41e62df7aefc3c7f076ebd7fe8368c9fe1`](https://github.com/NixOS/nixpkgs/commit/e840eb41e62df7aefc3c7f076ebd7fe8368c9fe1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e840eb41e62df7aefc3c7f076ebd7fe8368c9fe1..pull/601781/head))
Merge: [`45e5a5b91b113ac292f5c542ee10432b5666300b`](https://github.com/NixOS/nixpkgs/commit/45e5a5b91b113ac292f5c542ee10432b5666300b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49122874786/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cnx8vnf182v0pm5lavlkf038w1k0k26y-lomiri-session-0.4 \
  /nix/store/x45i1ilcbsr1zfdlyigqx2a5qrjziajr-uade-3.05
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/byaa14ar893mj5rpf6sfh9y0nm8srv22-uade-3.05 \
  /nix/store/kx7rcxqfb81ic80lj4k3vdf1x7vycmjp-lomiri-session-0.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m5aybmj477vrps3kar7f9yvnlcngfpyw-uade-3.05
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- uade
- lomiri.lomiri-session

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- uade
- lomiri.lomiri-session

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- uade
