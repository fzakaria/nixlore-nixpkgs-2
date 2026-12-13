From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icon-lang, latex2html, noweb and 1 more: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 09:08:46 +0000
Message-ID: <601271.c7669496223@nixpkgs.nixlore.dev>
In-Reply-To: <601271@nixpkgs.nixlore.dev>
References: <601271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601271#issuecomment-7669496223
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601271`
Commit: [`441b5ba837b703b360fd0d4ec96578cb5d0135bf`](https://github.com/NixOS/nixpkgs/commit/441b5ba837b703b360fd0d4ec96578cb5d0135bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/441b5ba837b703b360fd0d4ec96578cb5d0135bf..pull/601271/head))
Merge: [`3b2c0f74604b235a399bd881fade1d905803142a`](https://github.com/NixOS/nixpkgs/commit/3b2c0f74604b235a399bd881fade1d905803142a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48974498177/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dg16183p7d4n3mycd58i9l7czr01vr1b-singular-4.4.1 \
  /nix/store/bn8pi71dr6hk9shrfjz4ml3f5zn63lkp-sage-10.9 \
  /nix/store/7v9aj4r0bpzcpp0zcrbg2wwziz68fza0-latex2html-2025 \
  /nix/store/q65a5d0f3k8dyvwy52fv65dq5axxpqn9-palp-2.21 \
  /nix/store/phh2v11683nf2wg4m6mrfplwjn2djhcs-icon-lang-9.5.25a \
  /nix/store/zr2lbivigalmmw7cfa734dkj59amvzmp-helm-secrets-4.7.6 \
  /nix/store/rmhm9f6mhrgk39jxsdibnz5m47jqjnkc-vimplugin-macaulay2-1.26.11 \
  /nix/store/3qkq6pg7ai07hsqkva7i9livv94hjqva-macaulay2-1.26.11 \
  /nix/store/p2lff68bbard3qdxg2apqgakh2spy66n-sage-10.9 \
  /nix/store/6v72b9ymirqmir9mvbjzsd6c7ib7filp-polymake-4.15 \
  /nix/store/nbbqqhxmzdy93k58fj4s06y15hgqspkn-noweb-2.13 \
  /nix/store/xa8kzv9913d8afh7n2mr76468dkj2ga1-noweb-2.13-tex
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ycj2jffgj5sj0vhxzjic32lsxmih3bhm-sage-10.9 \
  /nix/store/j5s3krjcgmvnfh9pa35f7pq9pnx8pf2z-icon-lang-9.5.25a \
  /nix/store/fln85fpgfll02b4x3y2bgrzi91d6s528-sage-10.9 \
  /nix/store/yzfji2brxcyy986qwx4cz26gnjhp65xi-polymake-4.15 \
  /nix/store/rhmyw3kv2alzpp4fnzrwbgwkhd0dvd6b-latex2html-2025 \
  /nix/store/fin72wbk5d1cfsahl4j2wx378x22a8g9-vimplugin-macaulay2-1.26.11 \
  /nix/store/2z4dl2r90s52c8m67m20ym3cfzs6pbpj-noweb-2.13 \
  /nix/store/1yyva3k2brnz5cy7v5i7fl3kwqdyqvb1-singular-4.4.1 \
  /nix/store/0da8sd06l2yazfn0prrxhn88v5ax7pfj-helm-secrets-4.7.6 \
  /nix/store/rpfrlj74x7647dw47napc76nzviqzsyz-palp-2.21 \
  /nix/store/437f9ab3prq94va8mghgdaw3q9p7b4rw-macaulay2-1.26.11 \
  /nix/store/9pav2yv9vsi7qjnh0q0rvmcrwnz4gjk6-noweb-2.13-tex
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c29p3s5b34bh47xqiq6xbbsswvgf89b5-palp-2.21 \
  /nix/store/d7g63mcvxyxw151l6dp6fk4grqibq3ad-icon-lang-9.5.25a \
  /nix/store/jaa8v6q8crhhs3lz9m5g41b4i97zkf33-singular-4.4.1 \
  /nix/store/hhai9fvv0fhsj8mmbiphvwhfnwblhrkp-helm-secrets-4.7.6 \
  /nix/store/x9pmvk2xzgp0j929mbnwssldqn2cdjss-latex2html-2025 \
  /nix/store/qyc6ld720d16gjqhridllnr62q3w37j5-macaulay2-1.26.11 \
  /nix/store/3ikkp7743ks9087if7sckcyqzqdysap3-noweb-2.13-tex \
  /nix/store/qcjfwssz5id84xv3ggbjr2ql32f5396d-vimplugin-macaulay2-1.26.11 \
  /nix/store/h4b69xlql7790876d6dx39akdfcxf93q-noweb-2.13
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- icon-lang
- kubernetes-helmPlugins.helm-secrets
- noweb
- latex2html
- polymake
- palp
- macaulay2
- singular
- vimPlugins.macaulay2
- sage
- sageWithDoc

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- icon-lang
- kubernetes-helmPlugins.helm-secrets
- noweb
- latex2html
- polymake
- palp
- macaulay2
- singular
- vimPlugins.macaulay2
- sage
- sageWithDoc

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- sage
- sageWithDoc

  :white_check_mark: 8 packages built:

- icon-lang
- kubernetes-helmPlugins.helm-secrets
- latex2html
- macaulay2
- noweb
- palp
- singular
- vimPlugins.macaulay2
