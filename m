From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] alice-lg, bed, cunicu, go-import-lint and 2 more: enable structuredAttrs
Date: Sun, 13 Dec 2026 08:09:49 +0000
Message-ID: <601269.c7668722758@nixpkgs.nixlore.dev>
In-Reply-To: <601269@nixpkgs.nixlore.dev>
References: <601269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601269#issuecomment-7668722758
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601269`
Commit: [`e7e135e029936a9eb24aa3224a4db9474d56dc73`](https://github.com/NixOS/nixpkgs/commit/e7e135e029936a9eb24aa3224a4db9474d56dc73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7e135e029936a9eb24aa3224a4db9474d56dc73..pull/601269/head))
Merge: [`b1a1d3bb85a8b19c0a1b50fefb501ee6ebbe8ac6`](https://github.com/NixOS/nixpkgs/commit/b1a1d3bb85a8b19c0a1b50fefb501ee6ebbe8ac6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48974247254/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5fy0zp79qc9ya0s5rb23d0xj7kd2ckc2-cunicu-0.12.0 \
  /nix/store/gq3skqwxpxrqyw3x6d45nvspjvj81d6i-alice-lg-6.2.0 \
  /nix/store/j8yc4n3vlm2f72faj84xnfzl3xhp94y8-guesswidth-0.7.0 \
  /nix/store/w1mph984yxidm0ym861wahn5r5vmvrjc-go-import-lint-1.2.0 \
  /nix/store/f00p1x4wc32vj4f9364lkq3x2jf0mh6s-bed-0.2.9 \
  /nix/store/789khyylv2prnmr4kn4y049v1qb1hz13-gose-0.11.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/592mln64h282lmv9cy9qml983g6fr8f5-cunicu-0.12.0 \
  /nix/store/cxrb8agvsqhnd2wkzmmkawjjxbhcgs1j-bed-0.2.9 \
  /nix/store/vb5kb7h5krnwy1lradm7krg74cawahml-gose-0.11.10 \
  /nix/store/nycka0f9iwizhxnr0p8s571596yn6m02-go-import-lint-1.2.0 \
  /nix/store/38qb5mbnx1fkcgj2v6kqxd6sb48vmmgi-guesswidth-0.7.0 \
  /nix/store/bnfk3hyzsrqxh5dfd507g3c0bfh2g351-alice-lg-6.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/58s8yi03ql2dvrfygxb2fmvz2m54vz0r-alice-lg-6.2.0 \
  /nix/store/kd6m5nlqcd8ipi56s3vcknqp7dld0dn5-bed-0.2.9 \
  /nix/store/4adq6vk7kblfs9vbmz94bxkjra6y2ma0-go-import-lint-1.2.0 \
  /nix/store/8cybwysydygfkjdw0g856yi6vcj6lc1b-gose-0.11.10 \
  /nix/store/lz68yz33pqr0fr23knmyjgk0jyswf8p0-guesswidth-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- cunicu
- go-import-lint
- bed
- guesswidth
- gose
- alice-lg

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- bed
- go-import-lint
- cunicu
- guesswidth
- alice-lg
- gose

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- alice-lg
- bed
- go-import-lint
- gose
- guesswidth
