From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rectangle-packer: 2.0.5 -> 2.3.0
Date: Sat, 31 Oct 2026 13:05:54 +0000
Message-ID: <491537.c6543740837@nixpkgs.nixlore.dev>
In-Reply-To: <491537@nixpkgs.nixlore.dev>
References: <491537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491537#issuecomment-6543740837
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031130554.q5b4cGEabIDT_jnX3lFx-rJixYJVMIu_0tUJEfvjryI@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 491537`
Commit: [`cb2b0c34c4a8348c200cf60deb283ef7a990459c`](https://github.com/NixOS/nixpkgs/commit/cb2b0c34c4a8348c200cf60deb283ef7a990459c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb2b0c34c4a8348c200cf60deb283ef7a990459c..pull/491537/head))
Merge: [`e0eae50acc325c7dc502ef53fa8f79ef11548f26`](https://github.com/NixOS/nixpkgs/commit/e0eae50acc325c7dc502ef53fa8f79ef11548f26)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41201308692/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v4ljywddxbg2n08d4sbngpnq80rgk521-beeref-0.3.3-dist \
  /nix/store/wilrgqlsgf9dx3624kbazi5xb3rc96v0-python3.14-rectangle-packer-2.1.1-dist \
  /nix/store/m66fh2dj3cl8ls16phx1l51a3mzw0drn-python3.13-gdsfactory-9.45.0-dist \
  /nix/store/cnixz281wzq8vm12flk61wy74b79yj5p-beeref-0.3.3 \
  /nix/store/4l9xxbfs9j40900zdgig5g9zp897g7j8-python3.13-gdsfactory-9.45.0 \
  /nix/store/2jly1882rrqxa88pl64j7qi2bi5pzjb4-python3.13-kfactory-2.5.3 \
  /nix/store/dmia2c4x8vaah3apz9iwwzc7179wc9rx-python3.13-rectangle-packer-2.1.1-dist \
  /nix/store/5360dbpkld68dqr9mw79wxaakvrhbk5b-python3.13-kfactory-2.5.3-dist \
  /nix/store/q9i1xkwdj3a6wk6v3ay0pnqxjs877h5v-python3.13-rectangle-packer-2.1.1 \
  /nix/store/c8rc5jg42g5fbrw3rh1iv79mkfxzgp9r-python3.14-rectangle-packer-2.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z4ys30ivp17wfdhqaxv7rp96x34mxxsp-beeref-0.3.3-dist \
  /nix/store/pnpphwg9sanlw5b4ymnqacracjdgxhzk-beeref-0.3.3 \
  /nix/store/6f10pl1a3r0187avgwm7i5f200sqk1q4-python3.13-kfactory-2.5.3 \
  /nix/store/9y8hwcn3jzrwfag94wa9npmxqvbm6lyg-python3.13-kfactory-2.5.3-dist \
  /nix/store/rhswqv8vmg7iccw00i8vlqpy0zym4ss8-python3.13-rectangle-packer-2.1.1 \
  /nix/store/wqg8clhzzvsg76fi4clrdhm55zxrlwzm-python3.14-rectangle-packer-2.1.1 \
  /nix/store/g65pxspj60g8m3bbpy4jl77vv5jgswb0-python3.13-gdsfactory-9.45.0-dist \
  /nix/store/3i2mm7dcgig3rff5k1b1gv43rrk9h2xh-python3.13-gdsfactory-9.45.0 \
  /nix/store/p900vyvb4ggwy8b4a9f371sv7zzlhw9j-python3.14-rectangle-packer-2.1.1-dist \
  /nix/store/k3pc51pmplh3nvb4yqhyn1zz2hvq7w1b-python3.13-rectangle-packer-2.1.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jj4gbxvfjbps3w941lvl32w0kqmnwbgz-python3.13-kfactory-2.5.3-dist \
  /nix/store/f8m5qm75j7akxm4j95cc0nxxpx8csvz0-python3.14-rectangle-packer-2.1.1 \
  /nix/store/07rhw1y844rcm65bzj0n843ivrvpxpcb-python3.13-rectangle-packer-2.1.1 \
  /nix/store/48xw7322hs0i2ad6ikhd2bipwpqjdmch-python3.13-rectangle-packer-2.1.1-dist \
  /nix/store/agsi0v74rzsx62d8bj61xp7s5a7ligsf-python3.13-kfactory-2.5.3 \
  /nix/store/37cghcfbczsl9h5rna3iwvjaxff0c4b2-python3.14-rectangle-packer-2.1.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- beeref
- python313Packages.rectangle-packer
- python314Packages.rectangle-packer
- python313Packages.kfactory
- python313Packages.gdsfactory

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- beeref
- python313Packages.rectangle-packer
- python314Packages.rectangle-packer
- python313Packages.kfactory
- python313Packages.gdsfactory

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- beeref
- python313Packages.gdsfactory

  :white_check_mark: 3 packages built:

- python313Packages.kfactory
- python313Packages.rectangle-packer
- python314Packages.rectangle-packer
