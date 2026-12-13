From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fig2dev, osquery, xfig: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 12:34:30 +0000
Message-ID: <601520.c7672275578@nixpkgs.nixlore.dev>
In-Reply-To: <601520@nixpkgs.nixlore.dev>
References: <601520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601520#issuecomment-7672275578
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601520`
Commit: [`a72e68afadca267eeeaa09ba9644be8d64a5d728`](https://github.com/NixOS/nixpkgs/commit/a72e68afadca267eeeaa09ba9644be8d64a5d728) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a72e68afadca267eeeaa09ba9644be8d64a5d728..pull/601520/head))
Merge: [`b8b4609613bb98e93989fc1b969e3eefd0562299`](https://github.com/NixOS/nixpkgs/commit/b8b4609613bb98e93989fc1b969e3eefd0562299)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49023738869/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yyf1kjsfc2b3f74352qywjvkf4r7di2s-luksmeta-10 \
  /nix/store/znyr8k77rccw9kxcav7c532famaiqvjj-fig2dev-3.2.9a \
  /nix/store/7b0r2i52yll8wkg3xhcps6gv6xdkqzaj-clevis-24 \
  /nix/store/6z0rv3dy2a1xrr04pafwbhnli1rb6hlz-tang-15-man \
  /nix/store/jk72225yg69kfxvkizy2bvp7mzc0hy76-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/9vv4kp17hisg7chcnqic2b2jzdz6fhws-clevis-24-man \
  /nix/store/qx7kqnaar6pd248sxfddxqr98h3vaz4x-tang-15 \
  /nix/store/aw6z5pgnj2i3q2d93v4p21r2cddamjbf-dblatex-full-0.3.12 \
  /nix/store/3l324mm3b5zgrk83gxzm4xn8w6kx2p28-xfig-3.2.9a \
  /nix/store/rva2jjjmc7m9snvgksh4z17gppm2z48l-osquery-5.24.1 \
  /nix/store/vkcgwjmv6jxj75ych1xp1icldhqqlyzz-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/jpvi3kr38375lghrqm21xhway64jkjqz-skribilo-0.11.1 \
  /nix/store/b3hjbqw4rcbln6q62y6dxxyfwi0f418a-x11basic-1.28-65 \
  /nix/store/7s2v0qqhiw217vs3mwmy8yj76n47gxi8-rep-0.2.2 \
  /nix/store/cbibk2vs8bx8sr2v50zzjkhpc1fk4yfa-cyrus-imapd-3.12.5 \
  /nix/store/rnbh8a60fn7vj43388ghcraxz9k2r7qr-disorderfs-0.7.0 \
  /nix/store/d5ych0b91rsxcqy97y64c7pbzq248lv7-asciidoc-full-10.2.1 \
  /nix/store/qwzm407b99b3rgcx4zlmp0aym9a94sgc-asciidoc-full-10.2.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fpa9ikfcqrxv3a21v15sl80r81sf04fr-rep-0.2.2 \
  /nix/store/fdwlzinvpg7qqi0v3lij0wgcfzbjpkx2-asciidoc-full-10.2.1 \
  /nix/store/bz6v8gy693q6863r9a5csgyv7nnb1ff1-x11basic-1.28-65 \
  /nix/store/zg5rxf2lg49xbg3iv8xpcprz16fh8mrg-dblatex-full-0.3.12 \
  /nix/store/6ij2vndqyjxynlycq29v5v12y137zvg7-disorderfs-0.7.0 \
  /nix/store/zhq2w407jgsszi1mma5i30b9p806phjv-skribilo-0.11.1 \
  /nix/store/6000g1i17y7kb0jfv1wd4sxx6rhq1gy3-tang-15 \
  /nix/store/xjfjwjvzgdwznp8w6ssh8z65d7z4xyq9-clevis-24 \
  /nix/store/dgmig26k3bhnillrq0myz2l3q22sxw2l-asciidoc-full-10.2.1-dist \
  /nix/store/rkl2z3w2fqk60pay78q38xdaxyi2bg7z-fig2dev-3.2.9a \
  /nix/store/hlakz2gvf0qj42dq8jm4pyz30s7fazcf-osquery-5.24.1 \
  /nix/store/lv83jysz13qyfbk91xya1mi6psjpgna2-xfig-3.2.9a \
  /nix/store/i0p2ck13pwabdv9mxd4klrv6qhqgrvc5-luksmeta-10 \
  /nix/store/xd50jrv9x2j9rf3gwm14gw2c7qp9vsx0-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/i0a0ajrfzfhmjmszq5y9gwjw0yj0fsxn-tang-15-man \
  /nix/store/9jf7k1l7j39f78br7qccbg9fp7dwyixa-cyrus-imapd-3.12.5 \
  /nix/store/hjr7gm78lip2ppkiamf6wly3k6c0iyr9-clevis-24-man \
  /nix/store/3nfvra55gbjlakxxg5k52n159dcpmfn3-asciidoc-full-with-plugins-10.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bswgjv7rwfh47z0bnxr2chacghq4hl57-dblatex-full-0.3.12 \
  /nix/store/sw5svfsfwfm6wk9b9ph0bd05z33fhbi9-fig2dev-3.2.9a \
  /nix/store/iyjnqin39ihki57f0wcg31wxmwzq5w36-skribilo-0.11.1 \
  /nix/store/87r1riw8imlnxwkqlrhs28zlp99wiv7n-asciidoc-full-10.2.1-dist \
  /nix/store/8b7fgnm2zlwlndb9qma5g5mb9qh2sdaq-xfig-3.2.9a \
  /nix/store/cl0fi1lhwz98i3gvw3njjswlnk8vhk7v-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/26qxgvx8ab3d1hc8l0ski2nqfaz8n21q-asciidoc-full-10.2.1 \
  /nix/store/grdnpq60qgz0q33h1fgsb6gwc5zcqaxw-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/86dg2i5ha73sfpgdnza9xrac7q19a6m9-rep-0.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- asciidoc-full
- cyrus-imapd
- dblatexFull
- disorderfs
- fig2dev
- rep (kakounePlugins.rep)
- luksmeta
- asciidoc-full-with-plugins
- clevis
- tang
- skribilo
- xfig
- osquery
- x11basic

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- asciidoc-full
- cyrus-imapd
- dblatexFull
- disorderfs
- fig2dev
- rep (kakounePlugins.rep)
- asciidoc-full-with-plugins
- luksmeta
- skribilo
- clevis
- tang
- xfig
- osquery
- x11basic

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- dblatexFull
- fig2dev
- rep (kakounePlugins.rep)
- skribilo
- xfig
