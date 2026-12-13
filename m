From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bibtool, cloc, hd-idle, limitcpu: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 13:09:24 +0000
Message-ID: <601582.c7672847317@nixpkgs.nixlore.dev>
In-Reply-To: <601582@nixpkgs.nixlore.dev>
References: <601582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601582#issuecomment-7672847317
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601582`
Commit: [`b489cc31e47a570005facf7a3fe60c9b5e9cb19e`](https://github.com/NixOS/nixpkgs/commit/b489cc31e47a570005facf7a3fe60c9b5e9cb19e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b489cc31e47a570005facf7a3fe60c9b5e9cb19e..pull/601582/head))
Merge: [`a42b604a9be32ba9e446fa868ec64edbbf731287`](https://github.com/NixOS/nixpkgs/commit/a42b604a9be32ba9e446fa868ec64edbbf731287)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49042021532/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b2aqa90n7wj2jr4xxr2sir6z61bv4yd7-limitcpu-3.2 \
  /nix/store/lpa6lp8v6rnnkza6yh6n3z24fdg2c539-termpdf.py-2022-03-28 \
  /nix/store/rlf99f79n1aw74i8ipc6fdk4q9frxpq1-bibtool-2.68 \
  /nix/store/kwmgzldcfnpzk03h9lws4ca85dw4dmcd-termpdf.py-2022-03-28-dist \
  /nix/store/nlkxl7z1q0pv408977p2bfl7gbjhlbgn-hd-idle-1.22 \
  /nix/store/n0qqng2ncpyqzmpkv708if4fk98n4grb-cloc-2.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q73m9r8gpwh1rid96vrb4ljrxazhih69-cloc-2.12 \
  /nix/store/z0svpabldy290j2ih3g96j72aviigbda-bibtool-2.68 \
  /nix/store/2f0kknjgkjsnbaghcqccqbdrmc0mzz6l-hd-idle-1.22 \
  /nix/store/yy9qw72j19mk62cq7pw0zflibag3ns8i-termpdf.py-2022-03-28 \
  /nix/store/gkm5n3an55rykhz2p0k3f5ysf2nbb1jb-limitcpu-3.2 \
  /nix/store/p004b3qjlcmpxd2b14cai3dx39mypd0f-termpdf.py-2022-03-28-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1pajsv9smbmbys7s4m7n5l61agwq4w6p-cloc-2.12 \
  /nix/store/9mp2fzirkaxi5459xpicfgcq12n4lpmf-bibtool-2.68 \
  /nix/store/0p5wikybsyp2845367dm5crxx429263h-termpdf.py-2022-03-28 \
  /nix/store/0f3axgqci8pjkag386qhc9bm705jjsp5-termpdf.py-2022-03-28-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- bibtool
- limitcpu
- hd-idle
- cloc
- termpdfpy

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- bibtool
- limitcpu
- cloc
- hd-idle
- termpdfpy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- bibtool
- cloc
- termpdfpy
