From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shiny: pass pytest -o options as single arguments
Date: Sun, 13 Dec 2026 13:27:38 +0000
Message-ID: <601678.c7673147820@nixpkgs.nixlore.dev>
In-Reply-To: <601678@nixpkgs.nixlore.dev>
References: <601678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601678#issuecomment-7673147820
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601678`
Commit: [`77b5cab14af1beed9cfce038c2c2ed29bc0f2f53`](https://github.com/NixOS/nixpkgs/commit/77b5cab14af1beed9cfce038c2c2ed29bc0f2f53) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77b5cab14af1beed9cfce038c2c2ed29bc0f2f53..pull/601678/head))
Merge: [`9fef398ffa2e21ae11efd629bf7b2c4decebad9a`](https://github.com/NixOS/nixpkgs/commit/9fef398ffa2e21ae11efd629bf7b2c4decebad9a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49093129229/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5ybh1799jvmjmp5lc6x0980a1jk3v79q-python3.13-great-tables-0.21.0 \
  /nix/store/4h2dhh7nbgcqwk2hhx798aim36lrw91p-python3.14-shiny-1.7.0-dist \
  /nix/store/ri3v07lywba6vpvgfba3hq07jwyi1jzb-python3.13-shiny-1.7.0-dist \
  /nix/store/l7rhwdf8vx8nrmbh1rmfzlgby34bw72r-python3.13-shiny-1.7.0 \
  /nix/store/sr9dqdvhl3qpxf2lmlqv2zf73cq8l8pk-python3.14-shiny-1.7.0 \
  /nix/store/4iwa9cd11g33iqxamfxsdn7r71w7h4gf-python3.13-great-tables-0.21.0-dist \
  /nix/store/54maw1z06l4n98lr1rgy9qq41hk3l1l4-python3.14-great-tables-0.21.0 \
  /nix/store/nrwnhl1nlgz6qq40gii00vbzc9v8is5f-python3.14-great-tables-0.21.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pizxw0p53rz5df7kkiq8g4hrz260zss1-python3.14-shiny-1.7.0 \
  /nix/store/y7qckmfrs2d1ycc0wxv45fk3yy4n9gry-python3.14-great-tables-0.21.0-dist \
  /nix/store/nsh70638v0hkhjwr30gs7za3xapnm0bn-python3.13-great-tables-0.21.0-dist \
  /nix/store/h57k3qblsl3wkg7522w3qw26icxm4x17-python3.13-great-tables-0.21.0 \
  /nix/store/9lsjzh1nhn434sbpqvwvls7s82256rd3-python3.13-shiny-1.7.0-dist \
  /nix/store/p8mhkaymb7nn3slqrl7m0ln9smxvlj9d-python3.14-shiny-1.7.0-dist \
  /nix/store/h1l3hwwh8k7wbdv7ph3a75jwxwphlrm9-python3.13-shiny-1.7.0 \
  /nix/store/wkfw0s2wm2c421ycf635hsa0i4ci4q6m-python3.14-great-tables-0.21.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/492347zhj9788gk8cbwcbgc0fr51fmny-python3.13-shiny-1.7.0-dist \
  /nix/store/3clxd3lrz58srwvzjbdms9h2sa7zakxr-python3.14-shiny-1.7.0 \
  /nix/store/vn4ppv131gyds9ccpca1pcs4vnmp8jzc-python3.14-great-tables-0.21.0 \
  /nix/store/wg56iq3qkpbjakfvlm9ak922b7a76fdv-python3.14-great-tables-0.21.0-dist \
  /nix/store/cs5pd6595h9cq1vzdjfph7440hy1gcl7-python3.13-great-tables-0.21.0 \
  /nix/store/6nyfypcj3lmvigrwgr0nspzpp9vsp0sz-python3.14-shiny-1.7.0-dist \
  /nix/store/rw6svmp8nfqzdf21qpnbll495bg71h9n-python3.13-shiny-1.7.0 \
  /nix/store/fnkl2dn577q270c4cl7myx4rnvy3mhiw-python3.13-great-tables-0.21.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.great-tables
- python314Packages.shiny
- python313Packages.shiny
- python313Packages.great-tables

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.shiny
- python313Packages.great-tables
- python314Packages.great-tables
- python314Packages.shiny

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.great-tables
- python313Packages.shiny
- python314Packages.great-tables
- python314Packages.shiny
