From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] andi, apbs, blast-bin, libcifpp and 3 more: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:09:31 +0000
Message-ID: <601194.c7660871166@nixpkgs.nixlore.dev>
In-Reply-To: <601194@nixpkgs.nixlore.dev>
References: <601194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601194#issuecomment-7660871166
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601194`
Commit: [`4a92bfbf88fc2df20afb1b1c5f089cca0d32dd70`](https://github.com/NixOS/nixpkgs/commit/4a92bfbf88fc2df20afb1b1c5f089cca0d32dd70) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a92bfbf88fc2df20afb1b1c5f089cca0d32dd70..pull/601194/head))
Merge: [`d277eaca63d9a3af659a32a7bca0113a6ce70390`](https://github.com/NixOS/nixpkgs/commit/d277eaca63d9a3af659a32a7bca0113a6ce70390)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48956332984/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nh6bsbgfdcyh85fygpwg6rw0vv83wb1l-libcifpp-8.0.1 \
  /nix/store/4yrj9bh6wyrwq6d4lkzicmkg243hhxcd-metaphlan-4.3 \
  /nix/store/l6l179vp46hshmbmym7hjj8i425gnvj5-apbs-3.4.1 \
  /nix/store/6vlipzlvb5b11anpn4cka8h5vpnb50sq-metaphlan-4.3-dist \
  /nix/store/r0lb7icvk92b6qwz0q8rnfsvvw9v89ln-dssp-4.5.0 \
  /nix/store/xp6bhawpkrbks2cfclj8y23925hfsmhh-zenn-cli-0.5.4 \
  /nix/store/mwn349fk18a8ydxjajnjw700l7104py8-blast-bin-2.16.0 \
  /nix/store/jmf2zlg6hkp4qxgcc70s2ybyyl9rzrmm-phylophlan-3.2.1 \
  /nix/store/62pic042xp7i0nmzcc0b5cyc6icaavix-phylophlan-3.2.1-dist \
  /nix/store/c45hvh6lh2w01ii3x4y4hviqi3qlivwx-textlint-15.7.1 \
  /nix/store/p4fznaaq04sp3zsi28zml5p1x16lg11n-andi-1.15 \
  /nix/store/jb7317makd7dpa64nwwwjlhh32wb4d0g-mafft-7.526
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m30x62k8q18lgbnkhj6qdhlzc1c28mm8-libcifpp-8.0.1 \
  /nix/store/6l4bi46q88kz1mjvcddvcd8wdpz5hnbv-textlint-15.7.1 \
  /nix/store/vwrd6h447gw3j766p6hb13ss8p9cfp91-dssp-4.5.0 \
  /nix/store/69lbi1i82nfgdmajmcspfjs5pq8qjw62-apbs-3.4.1 \
  /nix/store/ds8f7m9qyy3qr6hy1xfv338bjmbbc03p-mafft-7.526 \
  /nix/store/jx1nzv1yvcy34hy7wqsvy418ir2szs28-zenn-cli-0.5.4 \
  /nix/store/63la5fv5imn43n60d6p0amc740lbyz6s-andi-1.15 \
  /nix/store/020cz1sw922vq3qh94bivkz3wh2h131x-blast-bin-2.16.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ylxap2166y4602y8f53mcymrp873sn08-libcifpp-8.0.1 \
  /nix/store/da3ir0cyin6y6v4dvqaw69xna9dmxcrz-blast-bin-2.16.0 \
  /nix/store/m8k27z0blfaad1hfj0ipplgjilq71xp5-andi-1.15 \
  /nix/store/b292zjpvylmgzfvr0hcqyzslz61bwz8n-mafft-7.526 \
  /nix/store/fh3aal7g9rkhl521392h3cjznmmbpfxh-zenn-cli-0.5.4 \
  /nix/store/l0pa03asfcaa8khcwj12dm27svs2v84g-textlint-15.7.1 \
  /nix/store/x9jkq1kjfcjg6aj6nb14g5scwg3ha1w0-apbs-3.4.1 \
  /nix/store/2hy7lkyrz913vgihxz5jahvnfzi8gg21-dssp-4.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- apbs
- dssp
- libcifpp
- mafft
- blast-bin
- andi
- textlint
- zenn-cli
- phylophlan
- metaphlan

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- apbs
- dssp
- libcifpp
- mafft
- blast-bin
- andi
- textlint
- zenn-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- andi
- apbs
- blast-bin
- dssp
- libcifpp
- mafft
- textlint
- zenn-cli
