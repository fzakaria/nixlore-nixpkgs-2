From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] audacious-bare, audacious-plugins and 4 more: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 12:20:30 +0000
Message-ID: <601499.c7672079297@nixpkgs.nixlore.dev>
In-Reply-To: <601499@nixpkgs.nixlore.dev>
References: <601499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601499#issuecomment-7672079297
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601499`
Commit: [`73061d1d45e5de25244c9158e3360df0932c3b5e`](https://github.com/NixOS/nixpkgs/commit/73061d1d45e5de25244c9158e3360df0932c3b5e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/73061d1d45e5de25244c9158e3360df0932c3b5e..pull/601499/head))
Merge: [`02e4a412e69e648b439c688050abdfea41fe8652`](https://github.com/NixOS/nixpkgs/commit/02e4a412e69e648b439c688050abdfea41fe8652)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49022436844/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/933ljsipwcffhccgn5wvwpn584r1s6zw-vgmstream-2168 \
  /nix/store/s7lp2w3y84rim35mvh5ndfc1ys63x1am-lenmus-6.0.1-unstable-2025-09-15 \
  /nix/store/lnx65sayslf8znbgy78k7zn6r1hbag4i-deadpixi-sam-unstable-2020-07-14 \
  /nix/store/spzsacpqldvxch0g7g0vzbd9x6khc5pc-mame-0.289 \
  /nix/store/ypjkfx526mvf7zkmkjd7cjssqjwsq3ji-audacious-4.6.2 \
  /nix/store/24k2zdnnf1sjvhmvrmdmyb0icl6vw8wz-tochd-0.13-unstable-2024-06-08-dist \
  /nix/store/sdgs4alw8cf7qw07zr81j8095vwlp2dp-craftos-pc-accelerated-2.8.3 \
  /nix/store/09frm89kkpm1v60q4c5v0lcikb7knwpg-mister-companion-8.11.0 \
  /nix/store/dxfwy42bnd83cc1f64rwld2nhkx3djkq-vgmstream-2168-audacious \
  /nix/store/2amb4170ir20m3mz5djw0y82m4sckck4-pngpp-0.2.10 \
  /nix/store/dni3v7b5linhwinaq5zl4vk9571k20pl-oxyromon-0.25.0 \
  /nix/store/5rhkq68y9gwx2qgqz8gnqy09x0nlsamp-tochd-0.13-unstable-2024-06-08 \
  /nix/store/cwac9win37z1gfv0sxx6psbi3w3gmz19-mame-0.289-tools \
  /nix/store/d39pax1yijw0b8vzap9j6zhbxd9y3ai3-craftos-pc-2.8.3 \
  /nix/store/b7vm39plh2rpmfphmvxswv2v4x893k3f-audacious-4.6.2 \
  /nix/store/y7lskjlr9gap3cxsq6wpwaigis3gq5nm-vscode-extension-jackmacwindows-craftos-pc-1.2.3 \
  /nix/store/hfnzh4ln28hp97ifw1qb7qm89h73xw8w-audacious-plugins-4.6.2 \
  /nix/store/ab0397mhr7il6scy46ylz6bwmackfp7f-amethyst-mod-manager-2.6.5 \
  /nix/store/xcdvcn0dbjqps6zqdywkrzqygzg5xxr7-amethyst-mod-manager-2.6.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fn66fxi7hl7jlh1aj7x1izlvqpxdcris-amethyst-mod-manager-2.6.5 \
  /nix/store/an9c6cikxl53xy0rvfngyam969ixm3x6-vgmstream-2168 \
  /nix/store/dvjfrw5rc2yqqrfzvnsc1fknwq3pvmki-craftos-pc-accelerated-2.8.3 \
  /nix/store/zs586dkaafxsvhycjfljsdvwbvc1k3y2-audacious-4.6.2 \
  /nix/store/96yyjmap69s5sgwyxmfcbqlis3zjwzkz-mister-companion-8.11.0 \
  /nix/store/wq3l1mkb9riw4cz3yf3j23ajlmn3hj98-pngpp-0.2.10 \
  /nix/store/wd4yjz8wwszx5z1wyz355h91lhk48han-amethyst-mod-manager-2.6.5 \
  /nix/store/04z675lslm8r7xly7mdbs9l1n1w040sl-lenmus-6.0.1-unstable-2025-09-15 \
  /nix/store/1dbmjsrxqrr9m0p3yj29yp0a1n9scc3p-oxyromon-0.25.0 \
  /nix/store/dbxfhiaaw4417jja3ldab6rckv9lpkkh-vgmstream-2168-audacious \
  /nix/store/6imjmh8hjivz43rapnxbcvnb18g1v1g1-tochd-0.13-unstable-2024-06-08-dist \
  /nix/store/1zkhk3mf7qcpjnvz3zw2hnikd09cz9m9-audacious-4.6.2 \
  /nix/store/iwxb5sd2lizv22z87afllw8yai1kbk3c-audacious-plugins-4.6.2 \
  /nix/store/gm1m4f7vm6s6f6jsnvlzaqlw4hr4hsnk-tochd-0.13-unstable-2024-06-08 \
  /nix/store/pfnk78rp6rravzzigq8q9vwmp1yczjlx-mame-0.289-tools \
  /nix/store/1r2mf78nkyck0rq6h76dh9yvi18p2rjq-deadpixi-sam-unstable-2020-07-14 \
  /nix/store/81f8f9ans97mn3llbffmh2pi55fidgb6-mame-0.289 \
  /nix/store/kqm1bbajhr06y51izd8x61p7znr4rcrn-craftos-pc-2.8.3 \
  /nix/store/gvlkyw4x9haff1iv9f5zns9h7iyvd5b8-vscode-extension-jackmacwindows-craftos-pc-1.2.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wznx0nh9yvgdn3ina453c80h3gv44nsh-tochd-0.13-unstable-2024-06-08-dist \
  /nix/store/1klsdh97ikr550xgi8g05qjzf6ajslkk-vscode-extension-jackmacwindows-craftos-pc-1.2.3 \
  /nix/store/r7xvjvaw77i7794j094pagxr735hw4c9-tochd-0.13-unstable-2024-06-08 \
  /nix/store/v331n2qs82nni3r89q08sd88j63s29fp-lenmus-6.0.1-unstable-2025-09-15 \
  /nix/store/1zf3jh4lla4i0mbdj6cbcbsdavjx9wy4-craftos-pc-2.8.3 \
  /nix/store/z0721669zi5zlipkwq006xdx0qijjc6y-oxyromon-0.25.0 \
  /nix/store/pfz5yhib9h3b814bs7li9ls2znp44il2-mame-0.289-tools \
  /nix/store/7kyyql1vjpgw3anpfc558pvh8k7rxspv-pngpp-0.2.10 \
  /nix/store/28pj0yd4kx3ni81yfk50bjsxs4avmqsh-mame-0.289 \
  /nix/store/y4y265l4xvwnskjnicqpdg170ydx4yn8-mister-companion-8.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- audacious
- audacious-bare
- audacious-plugins
- craftos-pc
- craftos-pc-accelerated
- deadpixi-sam-unstable
- lenmus
- mame (mame-tools)
- mister-companion
- oxyromon
- pngpp
- tochd
- vgmstream
- vscode-extensions.jackmacwindows.craftos-pc
- amethyst-mod-manager-unfree
- amethyst-mod-manager

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- audacious
- audacious-bare
- audacious-plugins
- craftos-pc
- craftos-pc-accelerated
- deadpixi-sam-unstable
- amethyst-mod-manager
- amethyst-mod-manager-unfree
- mame (mame-tools)
- mister-companion
- pngpp
- tochd
- vgmstream
- vscode-extensions.jackmacwindows.craftos-pc
- oxyromon
- lenmus

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- craftos-pc-accelerated

  :white_check_mark: 8 packages built:

- craftos-pc
- lenmus
- mame (mame-tools)
- mister-companion
- oxyromon
- pngpp
- tochd
- vscode-extensions.jackmacwindows.craftos-pc
