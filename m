From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asciidoctorj, micronaut, spring-boot-cli, sshoogr, visualvm: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 01:36:14 +0000
Message-ID: <601209.c7663735119@nixpkgs.nixlore.dev>
In-Reply-To: <601209@nixpkgs.nixlore.dev>
References: <601209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601209#issuecomment-7663735119
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601209`
Commit: [`f0949b597953d6d597ccf0ac9a4990d8ef05403e`](https://github.com/NixOS/nixpkgs/commit/f0949b597953d6d597ccf0ac9a4990d8ef05403e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0949b597953d6d597ccf0ac9a4990d8ef05403e..pull/601209/head))
Merge: [`a7443859070b2186320fd4e1b2e4de72119f811c`](https://github.com/NixOS/nixpkgs/commit/a7443859070b2186320fd4e1b2e4de72119f811c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48957160615/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a2k962554iw9352xw08si3mkz0wp6ccq-spring-boot-cli-4.1.1 \
  /nix/store/yd27wy8q8npp6zccwv5i9yns67fcgwyv-asciidoctorj-3.0.1 \
  /nix/store/yikifbrh47knshiv2w97qb87vk9qdmb3-sshoogr-0.9.26 \
  /nix/store/nbzvs5c02wyaz116j8jx9n14a5g5ghg4-visualvm-2.2.1 \
  /nix/store/vvlbw8i06g1ig3pr92zqc6g0mb11x2mz-micronaut-5.1.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7s5pi7ngaf14j1v99zrc8xxfndq24r0p-micronaut-5.1.5 \
  /nix/store/5vvc0cchmjllmxygwyfji8pg77qi8mrg-visualvm-2.2.1 \
  /nix/store/vyypsxxav5k08fbprafbl8ysg97f6zq0-spring-boot-cli-4.1.1 \
  /nix/store/kdgkjz1hn15w1ldmrpiwwn0nj7w428rj-sshoogr-0.9.26 \
  /nix/store/xz4a74r7a2xypj118pmlnhmpf9829c38-asciidoctorj-3.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hp9yl62z7wfvl9sgimw8hhfx0yx7h4j9-visualvm-2.2.1 \
  /nix/store/s5k4j6d3pgl2gyr2a2v2j9h64waj7yz5-sshoogr-0.9.26 \
  /nix/store/m6bca7qzvpyqyp1schswx1kj2sdx7vaq-asciidoctorj-3.0.1 \
  /nix/store/qxmsp1651c2mnnlli38rka58i7bgral2-micronaut-5.1.5 \
  /nix/store/7yia7g42b5pyv83zfmg9v0bjhl37p6dx-spring-boot-cli-4.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- asciidoctorj
- spring-boot-cli
- sshoogr
- visualvm
- micronaut

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- spring-boot-cli
- sshoogr
- visualvm
- asciidoctorj
- micronaut

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- asciidoctorj
- micronaut
- spring-boot-cli
- sshoogr
- visualvm
