From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] agi, focuswriter, netbeans, scala_2_{12,13}: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 06:26:51 +0000
Message-ID: <601260.c7667432549@nixpkgs.nixlore.dev>
In-Reply-To: <601260@nixpkgs.nixlore.dev>
References: <601260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601260#issuecomment-7667432549
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601260`
Commit: [`21a9ce29e64d20b877d73d12fd4562590a8566ad`](https://github.com/NixOS/nixpkgs/commit/21a9ce29e64d20b877d73d12fd4562590a8566ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/21a9ce29e64d20b877d73d12fd4562590a8566ad..pull/601260/head))
Merge: [`a7225402047108705730a655c24eee553a858128`](https://github.com/NixOS/nixpkgs/commit/a7225402047108705730a655c24eee553a858128)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48973782330/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vk3jgldpwi4nzyfgjg5iwng3ga6xp7l4-scala-2.12.18 \
  /nix/store/sgdz9q2h9cjsc6fjwg22cbi61mskvrvd-agi-3.3.1 \
  /nix/store/30l4b4pjlkz19hx12bjsdk0ahw4w55bl-scala-2.13.15 \
  /nix/store/qapaqnlf0sda795yymb1xsyhlm59pzdh-focuswriter-1.9.1 \
  /nix/store/db8w9s73p1q2cx0q256821sffwq8p0bw-netbeans-32
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5xhchhrqhzrnxrvbfcvcy8lyinji5c6p-focuswriter-1.9.1 \
  /nix/store/y1fvkg8s60z070l95s5gvjv20i75vypb-netbeans-32 \
  /nix/store/5j1ck090x5v8rp7g5f92czc93wbiq68j-scala-2.13.15 \
  /nix/store/56qvsc48cchv67lh4zy6nzjp0lyky92j-scala-2.12.18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/34v9s84i3nbk4cbf1j8k6171400k3mmh-scala-2.13.15 \
  /nix/store/1vbxj58ljajc4r4m2068kqm32cvgc8hm-scala-2.12.18 \
  /nix/store/cr6a24v0nfi5kj9c95wwqmpxnc1n71zg-netbeans-32
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- agi
- scala_2_12
- scala_2_13
- netbeans
- focuswriter

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- scala_2_12
- scala_2_13
- netbeans
- focuswriter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- netbeans
- scala_2_12
- scala_2_13
