From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cups-brother-mfcl2800dw, dwarfs, proton-pass: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 12:52:23 +0000
Message-ID: <601565.c7672525589@nixpkgs.nixlore.dev>
In-Reply-To: <601565@nixpkgs.nixlore.dev>
References: <601565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601565#issuecomment-7672525589
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601565`
Commit: [`4d460a9a7a247045db6402eb7e1321042f7a18c1`](https://github.com/NixOS/nixpkgs/commit/4d460a9a7a247045db6402eb7e1321042f7a18c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d460a9a7a247045db6402eb7e1321042f7a18c1..pull/601565/head))
Merge: [`8e2b3aafecf67869f339859e789f7c5568690987`](https://github.com/NixOS/nixpkgs/commit/8e2b3aafecf67869f339859e789f7c5568690987)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49040962852/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hvfzwpf1knjv3gm2r2xc5z6r7v2p1ybi-dwarfs-0.15.10 \
  /nix/store/jhw1rqv6yzc74czcydz217nmhxpz9lfp-cups-brother-mfcl2800dw-4.1.0-1 \
  /nix/store/7vxsrz78wmnrdxkhj2ljg7bnqfw17z38-proton-pass-1.44.1 \
  /nix/store/m1sl36lqwdcmjwadr9yhqxyz3dr8nirf-gearlever-4.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7k1hpm51lwl6v3lq6qs20ahbi4ma795b-dwarfs-0.15.10 \
  /nix/store/5rl5h3hh1617f7m3rz485jd4yr7pm622-gearlever-4.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kkw95mdh9rs9kxdskmgh3yjy6mm2rfpc-proton-pass-1.44.1
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- dwarfs
- cups-brother-mfcl2800dw
- proton-pass
- gearlever

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- dwarfs
- gearlever

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- proton-pass
