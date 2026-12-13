From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dkimproxy, fetchmail, fetchmail_7, leafnode1 and 6 more: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 09:57:13 +0000
Message-ID: <601311.c7670138138@nixpkgs.nixlore.dev>
In-Reply-To: <601311@nixpkgs.nixlore.dev>
References: <601311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601311#issuecomment-7670138138
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601311`
Commit: [`451a2f603d41030cf14e59fadf6b4b9a8e14262f`](https://github.com/NixOS/nixpkgs/commit/451a2f603d41030cf14e59fadf6b4b9a8e14262f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/451a2f603d41030cf14e59fadf6b4b9a8e14262f..pull/601311/head))
Merge: [`9b36cc40a649302755115718ef1b35563df0dde2`](https://github.com/NixOS/nixpkgs/commit/9b36cc40a649302755115718ef1b35563df0dde2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48981710908/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7vik73anzcbx020a9p0ccp6z01p907xl-procmail-3.24 \
  /nix/store/f84l8lx7vnay989iz43ms6wv0y88vvj3-tmpmail-1.2.3 \
  /nix/store/qw4lv9gdww8fidcymifv5gzgmfbwmbwq-fetchmail-7.0.0-alpha11 \
  /nix/store/953m0h7zb60m68yl47ilgnga2ph4jfgi-nmh-1.8 \
  /nix/store/ggm73r7jkvp7ig9lj8y601blyvvwfppd-sieve-connect-0.90 \
  /nix/store/lmk7r8qhf6jgghf4i71d8pzhqp1yvm3j-mairix-0.24-unstable-2024-09-14 \
  /nix/store/gncszpzw5ddy9ldgrypvg0pvmignzfnz-fetchmail-6.6.7 \
  /nix/store/yv93bazwi4qs81f7gc0360srs6dkns9m-dkimproxy-1.4.1 \
  /nix/store/nhqya53gc2fk1g06j8wfn8pr55qmiss1-leafnode-1.12.0 \
  /nix/store/4kr5lp1h1phcjl2k31003v0bmzwlxdg4-mutt-wizard-3.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/19cj31xm30ih9g9bjph7h7v6xg5bnm4b-tmpmail-1.2.3 \
  /nix/store/cwlb2ni9kpas50yl5rb2k0lzlm3x9m6r-leafnode-1.12.0 \
  /nix/store/3n4wnnxq4phlxr472b3rnp96p8p3kkjl-dkimproxy-1.4.1 \
  /nix/store/9wqmw2fph9k85slq3gqkr878jlr0y593-nmh-1.8 \
  /nix/store/mdg0gyzjgx3h1c4px3slkf1qd4mj37hz-sieve-connect-0.90 \
  /nix/store/fd4csr6qljf2bjpz120qmg0xqqdbfavc-fetchmail-7.0.0-alpha11 \
  /nix/store/s83n52dbag255rnjjxmi4fjy8fdknqj3-mutt-wizard-3.3.1 \
  /nix/store/74ab198ldr8pij1qqgkr0cg4va8kx83r-fetchmail-6.6.7 \
  /nix/store/fw2kdha034a3k121zvbbmn5wmaq0nbrh-procmail-3.24 \
  /nix/store/az570q8j8lv4xdlbgzcp70bfshdvsn96-mairix-0.24-unstable-2024-09-14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1db12i7nwp01i8hf2054hsf43fhm6ahm-dkimproxy-1.4.1 \
  /nix/store/qfcfcd3ms1pl9bpa5yis1dds5ws84754-procmail-3.24 \
  /nix/store/vfss4saz4r089jsid7v5zz5p0nlznjgq-leafnode-1.12.0 \
  /nix/store/w19xzwh31rd79qr0qwbcis5c97cp2q2l-fetchmail-6.6.7 \
  /nix/store/vcvifm45vax59qrhwhsg7gm807nc8jzn-mutt-wizard-3.3.1 \
  /nix/store/8xspzyk1905am3zif3mfz6v5b85hp16d-fetchmail-7.0.0-alpha11 \
  /nix/store/k5jp782k6yr8rp28yvffarkzfzlhmmkr-mairix-0.24-unstable-2024-09-14 \
  /nix/store/vg421vjgnx41bzcdcn3srlai2lxs8w9q-tmpmail-1.2.3 \
  /nix/store/mf2h5rx7nmhh7550znspk6filii0g8yw-sieve-connect-0.90 \
  /nix/store/00zfhgv4wc3a2m2ilxr6pb38dqlpschi-nmh-1.8
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- fetchmail
- leafnode1
- mairix
- mutt-wizard
- dkimproxy
- procmail
- fetchmail_7
- sieve-connect
- nmh
- tmpmail

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- fetchmail
- leafnode1
- dkimproxy
- mutt-wizard
- mairix
- procmail
- fetchmail_7
- sieve-connect
- nmh
- tmpmail

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- dkimproxy
- fetchmail
- fetchmail_7
- leafnode1
- mairix
- mutt-wizard
- nmh
- procmail
- sieve-connect
- tmpmail
