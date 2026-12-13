From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asn, iptraf-ng, profanity, profile-cleaner: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 04:44:50 +0000
Message-ID: <601251.c7666135196@nixpkgs.nixlore.dev>
In-Reply-To: <601251@nixpkgs.nixlore.dev>
References: <601251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601251#issuecomment-7666135196
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601251`
Commit: [`03a04089bba5d5c3b01ff22e1caf726c71e8bac4`](https://github.com/NixOS/nixpkgs/commit/03a04089bba5d5c3b01ff22e1caf726c71e8bac4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03a04089bba5d5c3b01ff22e1caf726c71e8bac4..pull/601251/head))
Merge: [`221e23a9c5677f41a1e30b714bbb3d751fcffc4b`](https://github.com/NixOS/nixpkgs/commit/221e23a9c5677f41a1e30b714bbb3d751fcffc4b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48973182167/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1kagy3mnrsw5rp9kirm7rp6zpgqbi9bp-iptraf-ng-1.2.2 \
  /nix/store/laqixpbx1c6syh23a1q704lcdxwik32a-profile-cleaner-2.46 \
  /nix/store/8ccfs8nb285yl1ijz1xgwai2p10wwq0s-profanity-0.20.0 \
  /nix/store/srvzlqj8qr41hynjgqrjdkg7bs0ccdvp-asn-0.83.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0ix0lnyxzlvf0pjkmvy2cj3dl4xw1pgi-profile-cleaner-2.46 \
  /nix/store/83pljg3h6g8ks0nd9r0k63d48acaixip-iptraf-ng-1.2.2 \
  /nix/store/s717f4hbismd28ghhlmpmb06nm3sf7k6-profanity-0.20.0 \
  /nix/store/11zicz9ii84xwjsk2qw8gx0abzynx8yb-asn-0.83.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gfsmgsq8skzph432xb4lhvsbpb9nwljx-asn-0.83.0 \
  /nix/store/9fl9zyffhgc39vp0qa5sq1qxnyxw2jqj-profanity-0.20.0 \
  /nix/store/m3xk4zv4ir64glclvh6xvy2m3z1732l5-profile-cleaner-2.46
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- iptraf-ng
- profile-cleaner
- asn
- profanity

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- iptraf-ng
- profile-cleaner
- asn
- profanity

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- asn
- profanity
- profile-cleaner
