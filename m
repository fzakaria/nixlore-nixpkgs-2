From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ammonite, avfs, httrack, nikto, xbase: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:38:08 +0000
Message-ID: <601270.c7670691374@nixpkgs.nixlore.dev>
In-Reply-To: <601270@nixpkgs.nixlore.dev>
References: <601270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601270#issuecomment-7670691374
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601270`
Commit: [`079c8cdaaa6f69e000d420014ae637151288486c`](https://github.com/NixOS/nixpkgs/commit/079c8cdaaa6f69e000d420014ae637151288486c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/079c8cdaaa6f69e000d420014ae637151288486c..pull/601270/head))
Merge: [`3567a7ea4706c9b09e77a4fc4959d23f6609b11a`](https://github.com/NixOS/nixpkgs/commit/3567a7ea4706c9b09e77a4fc4959d23f6609b11a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49022049017/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qf9mdbr1pz92yyfi84qvn6w2f52iy77h-xbase-3.1.2 \
  /nix/store/4nj8gjg5dvb46kflz9k9flpzh8kl6fx6-ammonite-3.0.9 \
  /nix/store/bn2fg12wip8x3cl2rn7ynws6s7ysrqyj-httraqt-1.4.11 \
  /nix/store/cw85zgfs1r4ssyipff0xmvgmv1dwi7nr-ammonite-3.0.9 \
  /nix/store/3c2fk6cnfic8j8zac871bbq0g6jw8ba2-nikto-2.6.1 \
  /nix/store/yshxls4rdmn3px2w4zawfiy98pg1qmr5-httrack-3.51.0 \
  /nix/store/92fnrd5vf6pyk6fvh3afgkd8ssagy42h-ammonite-3.0.9 \
  /nix/store/cfwq1k9pm96ifs6j1n4f4ksrvh1n55lr-avfs-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/52rkkfazjz4066l50rjcsy3pfmq4v7j2-httraqt-1.4.11 \
  /nix/store/09jw9aysafv3jhfnlwggkydzaab9jcjv-xbase-3.1.2 \
  /nix/store/84knv0dwx15p3bj8lrjikm0pap48mdm5-httrack-3.51.0 \
  /nix/store/1miapq68l5gigvfb5v6vv6s4d2c8lwij-ammonite-3.0.9 \
  /nix/store/m644xdqzhgqg7jiy1mrz27k10cq9hpm5-avfs-1.3.0 \
  /nix/store/lg120hg43h44ihim79lqxa0fvvrkhphx-ammonite-3.0.9 \
  /nix/store/blprlzg20m6v1bwvw9agbp2ls63ami87-ammonite-3.0.9 \
  /nix/store/76ndahaqlglnxnry5j7zzcmsvfb3n9b6-nikto-2.6.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ks8fgpp2vj6dgh6c0b3k4sd4maqw19qk-ammonite-3.0.9 \
  /nix/store/mpg2kckp5nkjdlfnxy8mpwdygrsb1dq8-httrack-3.51.0 \
  /nix/store/k30ia62z6pll2lhvxynvjvra1zv33wcs-ammonite-3.0.9 \
  /nix/store/b0wj9lc8mr1zgzh7048yp7mbyvsnd0j1-ammonite-3.0.9 \
  /nix/store/bbxxdp9arwbnrvqi13r6zpna6p9sc9pq-avfs-1.3.0 \
  /nix/store/1y4x9k7wc6hzv8my30phg4rdmralciy6-nikto-2.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- ammonite_2_13
- ammonite (ammonite_3_3)
- httrack
- ammonite_2_12
- nikto
- xbase
- avfs
- httraqt

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- ammonite_2_12
- ammonite_2_13
- avfs
- httrack
- ammonite (ammonite_3_3)
- nikto
- xbase
- httraqt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- ammonite (ammonite_3_3)
- ammonite_2_12
- ammonite_2_13
- avfs
- httrack
- nikto
