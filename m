From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] globalplatform, libnfc-nci, rastertoezpl and 2 more: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:51:21 +0000
Message-ID: <601201.c7662310135@nixpkgs.nixlore.dev>
In-Reply-To: <601201@nixpkgs.nixlore.dev>
References: <601201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601201#issuecomment-7662310135
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601201`
Commit: [`f23ffdf6ce7cd687a7d659898aeb88a1827bdfba`](https://github.com/NixOS/nixpkgs/commit/f23ffdf6ce7cd687a7d659898aeb88a1827bdfba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f23ffdf6ce7cd687a7d659898aeb88a1827bdfba..pull/601201/head))
Merge: [`214a793bf0d20613ca11a35751f0b54258b51045`](https://github.com/NixOS/nixpkgs/commit/214a793bf0d20613ca11a35751f0b54258b51045)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48956801427/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ccrwfhf3i96vzvvv7jvgz0cbnag561cm-libnfc-nci-2.4.1-unstable-2026-08-11 \
  /nix/store/ba34753cb7z9w62mzb536y7c3iahc4sh-globalplatform-3.0.0 \
  /nix/store/0pxvidm3f0w9gprqy7bc5p29wqx6q92v-vsmartcard-pcsc-relay-0.10 \
  /nix/store/r9qyd2zqzd3i8l6xybv5ssm1sf1lyyll-vsmartcard-vpcd-0.10 \
  /nix/store/nxvyjzf3xnc4kzb674nz7j2cyladrl8g-ifdnfc-nci-0.2.1 \
  /nix/store/ddzghgbpklxa44xa1xf7xwzcyrm7bq08-rastertoezpl-1.1.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z5l35dlznj6a3340yf39sjmhypkcb348-rastertoezpl-1.1.12 \
  /nix/store/iyvyrnbnpi8i3ya7b5i5qx7xalxd127p-vsmartcard-vpcd-0.10 \
  /nix/store/3wl1dj1c9v3yh9zlz0vx41r7wic05n9c-globalplatform-3.0.0 \
  /nix/store/yc6p27pbdzij2b6n1dcwgq5qg3wzdry3-ifdnfc-nci-0.2.1 \
  /nix/store/indibn5w0m520k30053fi02vrlipddhq-vsmartcard-pcsc-relay-0.10 \
  /nix/store/5qlj0fzpvxf7v52pbk7hp2b5phh4b2r5-libnfc-nci-2.4.1-unstable-2026-08-11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2baain22cqc8brajrc4753fhvij4jpyn-globalplatform-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- libnfc-nci
- ifdnfc-nci
- rastertoezpl
- vsmartcard-pcsc-relay
- vsmartcard-vpcd
- globalplatform

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- libnfc-nci
- ifdnfc-nci
- rastertoezpl
- vsmartcard-pcsc-relay
- vsmartcard-vpcd
- globalplatform

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- globalplatform
