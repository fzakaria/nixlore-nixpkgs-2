From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coturn, dune3d, qdmr, tacacsplus: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 09:03:01 +0000
Message-ID: <601289.c7669416940@nixpkgs.nixlore.dev>
In-Reply-To: <601289@nixpkgs.nixlore.dev>
References: <601289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601289#issuecomment-7669416940
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601289`
Commit: [`eb0024a9f3871da1d07f1fee89de03a28a37b012`](https://github.com/NixOS/nixpkgs/commit/eb0024a9f3871da1d07f1fee89de03a28a37b012) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb0024a9f3871da1d07f1fee89de03a28a37b012..pull/601289/head))
Merge: [`68018d018d67c05bf1d48e0d825c2c0ad11bb52e`](https://github.com/NixOS/nixpkgs/commit/68018d018d67c05bf1d48e0d825c2c0ad11bb52e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48980636164/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/08k9wcr96l6nfyj7k9ykz22iyyrx0rqw-turn-rs-4.1.6 \
  /nix/store/n3107hc5j02yrmx4bq98hpaa4k7sf0yj-qdmr-0.15.1 \
  /nix/store/zfwjddsyj21j03n21p993h34n5ayngqk-tacacsplus-4.0.4.32 \
  /nix/store/zw3p78pcrh9dlyc77x2a6b0npbp6fxi3-coturn-4.17.2 \
  /nix/store/07h3nnxa0pw26bpdimn4cv30j4vdab70-dune3d-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/di7cv6nwx7hyb8bv9yxns9pp60kqyqv0-qdmr-0.15.1 \
  /nix/store/fr71k6j2sxlsfjj266hr5vvql8kdaqh0-tacacsplus-4.0.4.32 \
  /nix/store/22mmci9k9c8xcbkpw3i80ciafhpbz519-dune3d-1.4.0 \
  /nix/store/ikzr7yv7g2gahz9xydcrwrccs7wrw507-coturn-4.17.2 \
  /nix/store/zi3lcncs6mfwyxsl3xaizzxj98qgjk2k-turn-rs-4.1.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5ap0sp4rdq5q543a8898srjsfklr6kb3-qdmr-0.15.1 \
  /nix/store/v6z3j43d6x53b07y683jkc715pqvwby0-coturn-4.17.2 \
  /nix/store/qk9lvn26g96c51mwwbbf2kbjjmripiad-dune3d-1.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- coturn
- tacacsplus
- turn-rs
- dune3d
- qdmr

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- coturn
- tacacsplus
- turn-rs
- dune3d
- qdmr

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- coturn
- dune3d
- qdmr
