From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] confy, meteor, palette, shipments and 3 more: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:41:52 +0000
Message-ID: <601197.c7662181098@nixpkgs.nixlore.dev>
In-Reply-To: <601197@nixpkgs.nixlore.dev>
References: <601197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601197#issuecomment-7662181098
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601197`
Commit: [`9a0400425204408af4e6c44d7fa9c81002be9efb`](https://github.com/NixOS/nixpkgs/commit/9a0400425204408af4e6c44d7fa9c81002be9efb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a0400425204408af4e6c44d7fa9c81002be9efb..pull/601197/head))
Merge: [`6bacca1c39e16474f7b02a64a9e80ce4c2ccaeae`](https://github.com/NixOS/nixpkgs/commit/6bacca1c39e16474f7b02a64a9e80ce4c2ccaeae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48956561944/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qhl28nm90v1qa3f94ydpplz09d5i9h0z-typography-0.3.0 \
  /nix/store/7ql1kqy6zrj589pg2vc7caqjf09fdn04-telegraph-0.1.8 \
  /nix/store/3sipxgb6yl3l1c025aza7lyrr1inc9f4-shipments-0.3.0 \
  /nix/store/yfxpfy7n0kqc12ir60wbbqph21ynyq00-palette-3.0.0 \
  /nix/store/206flbpfz28bqnsyph1nsv6k3nkq5203-meteor-3.5.2 \
  /nix/store/1kb5rrb90fmgslby5n7zzklsw3mnpm6g-confy-0.9.2 \
  /nix/store/89mkcgyvzmkvvhpifpacs37cq70px6zz-warehouse-2.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3zv2ybf3fci2gvpbx1fpy49r31hrmd26-typography-0.3.0 \
  /nix/store/qddfg7y4j4gqpc5wplq8qbqi9zqmvprz-telegraph-0.1.8 \
  /nix/store/zi85z30ssvlymjhxkq4flwcl5is7y7vx-shipments-0.3.0 \
  /nix/store/nwphrqidxsz7iybs33bdzwd1xlzqwy8c-warehouse-2.2.0 \
  /nix/store/rw3discci4pn7qsfvxwkb4jk4wbsiqcx-palette-3.0.0 \
  /nix/store/zzicif3v683pf570j0lvqk3aazcyrqxa-confy-0.9.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7kc8j2v5aqnv3nf0d4lwdgp4gkhxjxyb-confy-0.9.2 \
  /nix/store/qq75w7w98jf5kwlbfnc0f2fcinkl1ams-shipments-0.3.0 \
  /nix/store/xllqkiyvlbfv4swdjf0icclpzci4kgx1-meteor-3.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- meteor
- shipments
- telegraph
- confy
- palette
- typography
- warehouse

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- shipments
- telegraph
- confy
- palette
- typography
- warehouse

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- confy
- meteor
- shipments
