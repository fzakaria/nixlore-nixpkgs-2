From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] android-file-transfer, netproc, pyzy, uchmviewer: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 11:37:18 +0000
Message-ID: <601503.c7671482591@nixpkgs.nixlore.dev>
In-Reply-To: <601503@nixpkgs.nixlore.dev>
References: <601503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601503#issuecomment-7671482591
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601503`
Commit: [`926e4a43a6c120b1b5cc3b3f4b37564016abf88a`](https://github.com/NixOS/nixpkgs/commit/926e4a43a6c120b1b5cc3b3f4b37564016abf88a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/926e4a43a6c120b1b5cc3b3f4b37564016abf88a..pull/601503/head))
Merge: [`9a1bd0422572ca7cbb1ac4b414f2446a4a4e2551`](https://github.com/NixOS/nixpkgs/commit/9a1bd0422572ca7cbb1ac4b414f2446a4a4e2551)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49022708664/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0wgrvnx6qslgzqmqz7q9idmw68yvfbfi-netproc-0.6.7 \
  /nix/store/wyxb2sfb4203rp9fi2cjn1q2gxfxxrf0-android-file-transfer-4.6 \
  /nix/store/a14lhfvhpjsqz2j94y0hhsdqriwvzgr4-ibus-pinyin-1.5.1 \
  /nix/store/kd5ll42632fzrjy243ifv3gdmln2fdwl-pyzy-1.1-unstable-2026-02-28 \
  /nix/store/zwx62x4zc0jhriq2vsgiciqqjcl2gcwr-uchmviewer-8.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3qwycf9yrfx3kpj087g7cy5n3f9dwhx6-uchmviewer-8.6 \
  /nix/store/hxja2inff3pwqa7b6ir20fw4xfw8djwj-pyzy-1.1-unstable-2026-02-28 \
  /nix/store/xflr5jvm9pn4hd14d6h2n3cbs5bjzm3q-android-file-transfer-4.6 \
  /nix/store/c9hak8cnh0kdlf7p9mqc69hbhnspr2hb-netproc-0.6.7 \
  /nix/store/8qdpcsiairyp98ji0mbyfxdxfxi48d00-ibus-pinyin-1.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5nr4004c2j2zy0ic5q4yiff2yf2ahbn1-uchmviewer-8.6 \
  /nix/store/qadv9vc20sj9988gi1yfbisp9sfa33c3-android-file-transfer-4.6
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- netproc
- pyzy
- android-file-transfer
- ibus-engines.pinyin
- uchmviewer

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- netproc
- pyzy
- android-file-transfer
- ibus-engines.pinyin
- uchmviewer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- android-file-transfer
- uchmviewer
