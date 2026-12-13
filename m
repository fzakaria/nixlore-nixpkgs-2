From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] couchdb-dump, rofi-pulse-select, rofi-vpn: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 13:05:31 +0000
Message-ID: <601577.c7672765526@nixpkgs.nixlore.dev>
In-Reply-To: <601577@nixpkgs.nixlore.dev>
References: <601577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601577#issuecomment-7672765526
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601577`
Commit: [`9c1e884c232697e6494ff128949e4b09f4a0bb00`](https://github.com/NixOS/nixpkgs/commit/9c1e884c232697e6494ff128949e4b09f4a0bb00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c1e884c232697e6494ff128949e4b09f4a0bb00..pull/601577/head))
Merge: [`ac2982ed3e69ea22425eed92d4fc6dd8aeee87ef`](https://github.com/NixOS/nixpkgs/commit/ac2982ed3e69ea22425eed92d4fc6dd8aeee87ef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49041554551/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bzhj6rxnq7qf6anklr7kl74mxxn5wsns-rofi-vpn-0.2.0 \
  /nix/store/cxhmb1i21canv1fzjk29fmhabi3s980h-rofi-pulse-select-0.2.0 \
  /nix/store/7j3fg5bw9i6jj1fxc53350r4qar3scrs-couchdb-dump-0-unstable-2021-07-24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3kaiz40vhy3bz90rf3fdq0f433kd7i8x-couchdb-dump-0-unstable-2021-07-24 \
  /nix/store/s3xz2r6xbd671x6zy7s0yk75p5nrz240-rofi-vpn-0.2.0 \
  /nix/store/6gkqfqf20h7jndmssvf01zixrjvzpx3d-rofi-pulse-select-0.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8ymvl3i9ma7f4pjg8f49x12v194g414r-couchdb-dump-0-unstable-2021-07-24
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- couchdb-dump
- rofi-vpn
- rofi-pulse-select

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- couchdb-dump
- rofi-vpn
- rofi-pulse-select

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- couchdb-dump
