From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dlib: pass cmake flags through CMAKE_ARGS
Date: Sun, 13 Dec 2026 13:59:52 +0000
Message-ID: <601698.c7673638454@nixpkgs.nixlore.dev>
In-Reply-To: <601698@nixpkgs.nixlore.dev>
References: <601698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601698#issuecomment-7673638454
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601698`
Commit: [`bd7be355743f91ccbd91d0f5ef7bb927b2c9640b`](https://github.com/NixOS/nixpkgs/commit/bd7be355743f91ccbd91d0f5ef7bb927b2c9640b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd7be355743f91ccbd91d0f5ef7bb927b2c9640b..pull/601698/head))
Merge: [`08b2567dfdad9286d73d7c388a77f205cdcc2d06`](https://github.com/NixOS/nixpkgs/commit/08b2567dfdad9286d73d7c388a77f205cdcc2d06)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49094676597/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/chgpcyqafn5xyspmr6672nann0ap67mn-python3.13-face-recognition-1.3.0 \
  /nix/store/361nj6chy9pbcrv7ybv174jssf88pfi8-python3.13-dlib-20.0.1-dist \
  /nix/store/n2g1zb1ky8fw0iqq55qwb33h6qi67v4d-python3.14-face-recognition-1.3.0-dist \
  /nix/store/3pfv95jdq9ymmi393ijchcml7qprkx6i-python3.14-face-recognition-1.3.0 \
  /nix/store/hm7klyz5i9jidmd855pp2zcf6q3hlf5x-howdy-3.0.0 \
  /nix/store/cxcm6cccsnd1bhdmpyd012nwvkxiv7gx-python3.13-face-recognition-1.3.0-dist \
  /nix/store/8p3hxk0g71nigrhi8z7766q81l1r2fck-python3.14-dlib-20.0.1-dist \
  /nix/store/c0vnxlgypi28rw20p90lmyl1m80bf36p-python3.14-dlib-20.0.1 \
  /nix/store/hdhhy7s9wfvj6zgkbyfk6b3lll0hdfk7-python3.13-dlib-20.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bqf1wg6vxsqkwyxylzarv6xn9m6wpkxb-python3.14-face-recognition-1.3.0-dist \
  /nix/store/6ba7l5zmshacak45rg951hkabk0z5nrj-python3.13-dlib-20.0.1-dist \
  /nix/store/gjnijps8i2qmf5kn9w0fiv6qdbh6rsd1-python3.14-face-recognition-1.3.0 \
  /nix/store/4qy5s364pd5xf438ijxmijf6vj2dc11m-python3.13-face-recognition-1.3.0 \
  /nix/store/r9cn00h74dbnrhwhkxigyybc5d65firc-python3.14-dlib-20.0.1-dist \
  /nix/store/i7hyx98737lqnzh4ahx2nj792sqhhhz0-python3.13-face-recognition-1.3.0-dist \
  /nix/store/9wwqynm54aqs913d0qfsbclfyzj00hnm-python3.13-dlib-20.0.1 \
  /nix/store/qj3qyz9s7yh98slf0qrra7h5yddlpgjy-python3.14-dlib-20.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kb3jcjr9hbgqm787sivmgbqigg0109bs-python3.14-dlib-20.0.1 \
  /nix/store/fx6dkh1a3ajgq8fdlc5hg48jax9hfn73-python3.13-dlib-20.0.1-dist \
  /nix/store/9c4vcw413n0zwrddp2k0nxi7k08yxyqj-python3.14-face-recognition-1.3.0-dist \
  /nix/store/cqvn68k0ahid9spz2rxm7arv801j9mid-python3.13-face-recognition-1.3.0 \
  /nix/store/hd60nkpxz7q9csa7pxvmx1pn33cjwraa-python3.13-face-recognition-1.3.0-dist \
  /nix/store/pn8phi29wwaxxsr6zgjar7ygasj3kf0b-python3.14-face-recognition-1.3.0 \
  /nix/store/czcqd0s4fkkm9m1w1j8k7pbwjvvsrvsa-python3.14-dlib-20.0.1-dist \
  /nix/store/cf190x1dkwwl0xaf0qlgck3zn20r5fkn-python3.13-dlib-20.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.dlib
- python314Packages.dlib
- python314Packages.face-recognition
- python313Packages.face-recognition
- howdy

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.dlib
- python314Packages.dlib
- python314Packages.face-recognition
- python313Packages.face-recognition

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.dlib
- python313Packages.face-recognition
- python314Packages.dlib
- python314Packages.face-recognition
