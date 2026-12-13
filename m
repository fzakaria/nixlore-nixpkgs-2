From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] grb, kafka-cmak, mlvwm, scrub and 2 more: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 09:08:33 +0000
Message-ID: <601295.c7669493406@nixpkgs.nixlore.dev>
In-Reply-To: <601295@nixpkgs.nixlore.dev>
References: <601295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601295#issuecomment-7669493406
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601295`
Commit: [`a302c9e284afff477129e74f74d8d070f8a1e1ed`](https://github.com/NixOS/nixpkgs/commit/a302c9e284afff477129e74f74d8d070f8a1e1ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a302c9e284afff477129e74f74d8d070f8a1e1ed..pull/601295/head))
Merge: [`1cd4a6a91cb311985486d9583cf2e21a3f39fd65`](https://github.com/NixOS/nixpkgs/commit/1cd4a6a91cb311985486d9583cf2e21a3f39fd65)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48980875102/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i2rabdg387di4nsb8zjhm5agwlysg53q-xmrig-mo-6.27.0-mo1 \
  /nix/store/g96zg051gscs4mp0k0j5b10115ldyj6x-mlvwm-0.9.4 \
  /nix/store/d5imnma1crp6kxkqlwrxljds32df4yby-scrub-2.6.1 \
  /nix/store/xjss3lf76zbnn746mjyv72112jdnsvyl-vul-0-unstable-2022-07-02 \
  /nix/store/yjnxcjnvm6xqasrcda9rjk844qjn6j4z-grb-0-unstable-2022-07-02 \
  /nix/store/4r8cdx24cz0x2cc1bs82f2p8qrmkg4ih-xmrig-6.26.0 \
  /nix/store/3v3waw7lnpyd2pw3mhpgm8kszsjlbwbp-kafka-cmak-3.0.0.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2bzlvzcp9d4mdzq9r83k359kl5kpy7yq-vul-0-unstable-2022-07-02 \
  /nix/store/23syw5bhwik9fmx58x9rnr645s2sxlrm-grb-0-unstable-2022-07-02 \
  /nix/store/qy30rf6cqninp6zjx1ar49vc3dg13rv3-xmrig-6.26.0 \
  /nix/store/5rmcr3dpvkcb9azr95c8znpk0448pprx-xmrig-mo-6.27.0-mo1 \
  /nix/store/yrb8kik8341fdzq5zs5fv4bjyk62w85j-kafka-cmak-3.0.0.6 \
  /nix/store/a9nlzzdcgg29gixs2v6zp1109ni2c9j8-mlvwm-0.9.4 \
  /nix/store/7nkrz1mfsgcwdwl64sv9xfcxpzyvzgwa-scrub-2.6.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/68d6ckcncqvhhnzjb22zv7lajpccd3kg-kafka-cmak-3.0.0.6 \
  /nix/store/i1q7z147ph5szrw7aydnh82824ian8dr-scrub-2.6.1 \
  /nix/store/f0gfpmflp1y8gnj92k8lwybizch2aypp-xmrig-mo-6.27.0-mo1 \
  /nix/store/mbfw0ph8b5bwa4f7iinxs43sgab057sm-grb-0-unstable-2022-07-02 \
  /nix/store/qsza1wnn0rndkdbndizcqs63jwq781z5-xmrig-6.26.0 \
  /nix/store/55lcw8sj7gr9bvkc4q7c07g9hl7l4vvh-vul-0-unstable-2022-07-02
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- grb
- scrub
- vul
- mlvwm
- xmrig
- xmrig-mo
- kafka-cmak

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- grb
- scrub
- vul
- mlvwm
- xmrig
- xmrig-mo
- kafka-cmak

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- grb
- kafka-cmak
- scrub
- vul
- xmrig
- xmrig-mo
