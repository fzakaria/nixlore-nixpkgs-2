From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] aspectj, bonnmotion, funambol, galen and 5 more: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 12:47:35 +0000
Message-ID: <601527.c7672458307@nixpkgs.nixlore.dev>
In-Reply-To: <601527@nixpkgs.nixlore.dev>
References: <601527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601527#issuecomment-7672458307
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601527`
Commit: [`6222e92e5562edbf87163a68bf0b1895335ff5b8`](https://github.com/NixOS/nixpkgs/commit/6222e92e5562edbf87163a68bf0b1895335ff5b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6222e92e5562edbf87163a68bf0b1895335ff5b8..pull/601527/head))
Merge: [`e247b0a958c38ab6031083d297c51e82f84921e0`](https://github.com/NixOS/nixpkgs/commit/e247b0a958c38ab6031083d297c51e82f84921e0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49024119914/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2vv2z8qrlgx36xqx0wpw1a571m47hnm3-jflex-1.9.1 \
  /nix/store/mw8jpxj5m067qam6a7hn2mvmf0760ypz-galen-2.4.4 \
  /nix/store/6z2cwmikw3mwwwyv2skq8baxvn8dmyji-GeoIPJava-1.2.5 \
  /nix/store/6q865wc4lqyg6kby672v5l9sibyzgz24-leiningen-2.12.0 \
  /nix/store/v178s3ykdzx9ji0lcii5zbdn587xl9wh-aspectj-1.9.24 \
  /nix/store/rb0jw41mg6gwssdhnp0m8qjnxz2wwxih-gwt-java-2.4.0 \
  /nix/store/vwpfdh4rp6r17djj1r3mcv4izgah3ipr-bonnmotion-3.0.1 \
  /nix/store/zb0q5jws9vvb5vb835yhhlypp87vy35l-javacc-7.0.13 \
  /nix/store/k1vc0fqpjv6biim4l48hxh12zfv75gqm-funambol-client-cpp-9.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/csl2492pbb93f4m52p7nrdy31dpgjvcr-javacc-7.0.13 \
  /nix/store/3h0cpr2wbprk8y8d81whmzr6hvv13k9r-GeoIPJava-1.2.5 \
  /nix/store/a5v7hbb8zxglfyksszf6q91grs5kjjhh-jflex-1.9.1 \
  /nix/store/66q8v0cqyknrkbj3w4v2k5f2gfhj5l6q-bonnmotion-3.0.1 \
  /nix/store/hqvpvp3fjd4pcgp2wq102khlaa28whqp-funambol-client-cpp-9.0.0 \
  /nix/store/gf44kiy772fqlhh5gzmabv1b7mrxh8fn-aspectj-1.9.24 \
  /nix/store/l7r1bb2m28gx3saa3mwcnlc69bymkxb4-galen-2.4.4 \
  /nix/store/52vh1wzi6zk47pags0nqhay8y9djy1p5-gwt-java-2.4.0 \
  /nix/store/7m8hn4qgrs0wvkc5wff88npz55kss9r7-leiningen-2.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/34mqp7zhyk11zp72c90m1cxixzjhn400-funambol-client-cpp-9.0.0 \
  /nix/store/fa642bkmbgs01gzvz1pflmkc8p835iy1-jflex-1.9.1 \
  /nix/store/flnc6zpcgad2d09rjxilxy8bjqd4510y-leiningen-2.12.0 \
  /nix/store/dlgk5xrw6xfxv9pg7dd41algl7slbzh9-GeoIPJava-1.2.5 \
  /nix/store/np2x2hzjdr1yxvw64anvxdlrdigih2nl-javacc-7.0.13 \
  /nix/store/vjffmwyvac5h3pns3rxr7l8fq3jc4g01-aspectj-1.9.24 \
  /nix/store/64si88allqk63kpyfgh0ssga1fjrg4ln-gwt-java-2.4.0 \
  /nix/store/alla1i1z9dwk7zx540g66pgil72y6hz7-galen-2.4.4 \
  /nix/store/bb3c4bq6ndan4w3jw9ph82yc419lwyzg-bonnmotion-3.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- funambol
- galen
- aspectj
- gwt240
- bonnmotion
- jflex
- geoipjava
- javacc
- leiningen

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- funambol
- galen
- geoipjava
- bonnmotion
- gwt240
- jflex
- aspectj
- javacc
- leiningen

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- aspectj
- bonnmotion
- funambol
- galen
- geoipjava
- gwt240
- javacc
- jflex
- leiningen
