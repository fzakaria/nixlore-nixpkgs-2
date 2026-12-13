From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cups-brother-mfcl2750dw, networkaudiod, opencpn: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 14:52:17 +0000
Message-ID: <601773.c7674452540@nixpkgs.nixlore.dev>
In-Reply-To: <601773@nixpkgs.nixlore.dev>
References: <601773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601773#issuecomment-7674452540
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601773`
Commit: [`0176462ce758b140b1030fa21e5c1e5e102c8535`](https://github.com/NixOS/nixpkgs/commit/0176462ce758b140b1030fa21e5c1e5e102c8535) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0176462ce758b140b1030fa21e5c1e5e102c8535..pull/601773/head))
Merge: [`8cc30146aee05196082281abd0b7bee0f47b5f1d`](https://github.com/NixOS/nixpkgs/commit/8cc30146aee05196082281abd0b7bee0f47b5f1d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49122346148/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kdcclz1ggrfqq8a1wbl41g2p2ahwfpr2-cups-brother-mfcl2750dw-4.0.0-1 \
  /nix/store/mgdsralzpgzy13j99mia5aqvvsylqrgp-opencpn-5.14.2 \
  /nix/store/7rmd5v8425pyp1sfamjf3fpk7j4n1xkf-networkaudiod-4.1.1-46
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hw81sya1g1i5vynxdljp1hya0k9nh95v-networkaudiod-4.1.1-46 \
  /nix/store/889v063d4kfb3scfj8dv0gb488rwcw4q-opencpn-5.14.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/05y4r91b8a4sbf0bd45b0vdgkfq9afcz-opencpn-5.14.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- networkaudiod
- cups-brother-mfcl2750dw
- opencpn

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- networkaudiod
- opencpn

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- opencpn
