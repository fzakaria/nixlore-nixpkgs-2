From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bedops, genmap, samblaster, varscan: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 14:38:43 +0000
Message-ID: <601769.c7674245912@nixpkgs.nixlore.dev>
In-Reply-To: <601769@nixpkgs.nixlore.dev>
References: <601769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601769#issuecomment-7674245912
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601769`
Commit: [`8e654075f3ad5dafd71e91d02f669d6a47383fba`](https://github.com/NixOS/nixpkgs/commit/8e654075f3ad5dafd71e91d02f669d6a47383fba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e654075f3ad5dafd71e91d02f669d6a47383fba..pull/601769/head))
Merge: [`ed3349f54bf0c6107a0530507e390d4e81841455`](https://github.com/NixOS/nixpkgs/commit/ed3349f54bf0c6107a0530507e390d4e81841455)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49122081195/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kcwbvp8brbr00zzspy21ys7fckxpn6s6-varscan-2.4.6 \
  /nix/store/2zbq60vzz5z2q0mgc8b99glbk567mm2y-genmap-1.3.0 \
  /nix/store/bk33aj0p04q1b47l558p4mp9gysr55n2-bedops-2.4.42 \
  /nix/store/kjkywsqjlr0q0ss6k19wj6d3ml4h2v23-samblaster-0.1.26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p5pqblimsbfgc49mr6i8rhflc3hlhcg9-samblaster-0.1.26 \
  /nix/store/xw1448cmixim9l0ak7pd55n4d88jw36a-varscan-2.4.6 \
  /nix/store/10l1c2gpjpqr6w21dkmkxxpm09jaywqr-genmap-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bag09fkv4yrgbrksr11k6kfkqjdjmf7m-varscan-2.4.6
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- samblaster
- bedops
- genmap
- varscan

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- samblaster
- genmap
- varscan

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- varscan
