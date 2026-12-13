From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino-mk, betterlockscreen: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 15:00:18 +0000
Message-ID: <601787.c7674578785@nixpkgs.nixlore.dev>
In-Reply-To: <601787@nixpkgs.nixlore.dev>
References: <601787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601787#issuecomment-7674578785
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601787`
Commit: [`547011ef924b235788663dc891bd6d249d035d20`](https://github.com/NixOS/nixpkgs/commit/547011ef924b235788663dc891bd6d249d035d20) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/547011ef924b235788663dc891bd6d249d035d20..pull/601787/head))
Merge: [`8b842bbc568053a2aa4b8ad9242f94b1bc007cd4`](https://github.com/NixOS/nixpkgs/commit/8b842bbc568053a2aa4b8ad9242f94b1bc007cd4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49123406728/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yiswpg1243vkjb49nkc2jpvfzwi7vkai-betterlockscreen-4.4.0 \
  /nix/store/ldismlmlanvkk0sccyx5x61k6hfiw9k9-arduino-mk-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4921nsnad5kla3zp6zrds4fvah5ylzs1-arduino-mk-1.6.0 \
  /nix/store/kr5l6k1qd92kcjzvlply6lw2ndls3hp8-betterlockscreen-4.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rbzvp4ly2kdjdm35ma4ndg56slk3r6m7-arduino-mk-1.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- arduino-mk
- betterlockscreen

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- arduino-mk
- betterlockscreen

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- arduino-mk
