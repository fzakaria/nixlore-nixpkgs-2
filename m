From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] design, ibus-engines.libpinyin, jami, moserial: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:50:25 +0000
Message-ID: <601564.c7662297618@nixpkgs.nixlore.dev>
In-Reply-To: <601564@nixpkgs.nixlore.dev>
References: <601564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601564#issuecomment-7662297618
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601564`
Commit: [`93a729a7b03687e7064b5bfdf480b86fb078318d`](https://github.com/NixOS/nixpkgs/commit/93a729a7b03687e7064b5bfdf480b86fb078318d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93a729a7b03687e7064b5bfdf480b86fb078318d..pull/601564/head))
Merge: [`a6acc260fe0ea087d6a98c6146984834695ef909`](https://github.com/NixOS/nixpkgs/commit/a6acc260fe0ea087d6a98c6146984834695ef909)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49040841939/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8kdq1ijnpz01rw3m7a4rlx4pcxn6x29l-design-48-alpha1 \
  /nix/store/m0z20av169qxnxaadk7970lcydv5ik3g-ibus-libpinyin-1.16.6 \
  /nix/store/4q005xc8b3gfqgjsj2bilnskfll67ri5-jami-20260917.0 \
  /nix/store/4f3xxrnwz1cjac6a8xjaic835mxlh9q5-moserial-3.0.21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vsyha8g6g1bsj2015n7gfmh17fn6qpg8-moserial-3.0.21 \
  /nix/store/lz3w7428q7z06gg85x9b8013npvlss51-jami-20260917.0 \
  /nix/store/wwizpycj52ck5zz3yljzj56yc46gpsv6-ibus-libpinyin-1.16.6 \
  /nix/store/fi2hsdr9166mb2d0n37ka246fmywcvph-design-48-alpha1
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- ibus-engines.libpinyin
- design
- moserial
- jami

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- design
- moserial
- ibus-engines.libpinyin
- jami
