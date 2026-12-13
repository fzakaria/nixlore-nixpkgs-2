From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cataclysm-dda, gloox: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 15:50:43 +0000
Message-ID: <601782.c7675361688@nixpkgs.nixlore.dev>
In-Reply-To: <601782@nixpkgs.nixlore.dev>
References: <601782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601782#issuecomment-7675361688
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601782`
Commit: [`b94dfa4117600fd5bc032f2ec964dd878742c200`](https://github.com/NixOS/nixpkgs/commit/b94dfa4117600fd5bc032f2ec964dd878742c200) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b94dfa4117600fd5bc032f2ec964dd878742c200..pull/601782/head))
Merge: [`4c4a1209943b25d65a4203867b61e23a7c450097`](https://github.com/NixOS/nixpkgs/commit/4c4a1209943b25d65a4203867b61e23a7c450097)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49123012523/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x8g1q5h432dcwsb21b3yhic2y37a05fm-cataclysm-dda-0.I-1 \
  /nix/store/n9nzb6m6mh9svl8mrzg9xlrlcwc3smlq-gloox-1.0.28 \
  /nix/store/wq02d95sxid3ginibnhzajsf1ad3a85m-cataclysm-dda-git-2024-12-11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yc4vxf35ad1q01rg63fbgf863k690c6w-gloox-1.0.28 \
  /nix/store/bw10ynn7fdfjm7z55gagdv0lfwz41f7z-cataclysm-dda-0.I-1 \
  /nix/store/dagjbxpphw39nb6wxsp6m0qrza2msqlq-cataclysm-dda-git-2024-12-11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3vav7kbgmdzasjd4qb97chw7grhxnax6-cataclysm-dda-0.I-1 \
  /nix/store/z5r50blqw2wcfg87ikdm6zw9ppyfycsj-cataclysm-dda-git-2024-12-11 \
  /nix/store/526n3aimz9gaqldn6xcbwwh57k0z636c-gloox-1.0.28
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- gloox
- cataclysm-dda
- cataclysm-dda-git

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- gloox
- cataclysm-dda-git
- cataclysm-dda

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- cataclysm-dda
- cataclysm-dda-git
- gloox
