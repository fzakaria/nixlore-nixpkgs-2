From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] audio-mirroring, cfs-zen-tweaks, wg-friendly-peer-names: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 12:53:44 +0000
Message-ID: <601569.c7672545620@nixpkgs.nixlore.dev>
In-Reply-To: <601569@nixpkgs.nixlore.dev>
References: <601569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601569#issuecomment-7672545620
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601569`
Commit: [`5ad0a9a10401713981d66f24520e483db9b1eca7`](https://github.com/NixOS/nixpkgs/commit/5ad0a9a10401713981d66f24520e483db9b1eca7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ad0a9a10401713981d66f24520e483db9b1eca7..pull/601569/head))
Merge: [`5ceb71033b923015fab3ac4e239c4f702337ca3d`](https://github.com/NixOS/nixpkgs/commit/5ceb71033b923015fab3ac4e239c4f702337ca3d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49041082504/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l62029n6xkpzqhfyxp7x79idzp6y0jvm-audio-mirroring-0.1.3 \
  /nix/store/8sa21gnaswhsmnyv5mmvkk0mjnxgj86d-wg-friendly-peer-names-0-unstable-2021-12-10 \
  /nix/store/dxlrn4nsjn47cgskbqyxyhqq3mn2rlkh-cfs-zen-tweaks-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/znz3pc8jzwdyigj243da6xi46vmprmhs-wg-friendly-peer-names-0-unstable-2021-12-10 \
  /nix/store/2xzv201dvf8cspmmq8gpm9vrzjq88svn-cfs-zen-tweaks-1.3.0 \
  /nix/store/q4v1fv2g6alhq1m1by973a0r7222kkzh-audio-mirroring-0.1.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g269kh9y2193smbsjycskjfjmdh3gwn3-wg-friendly-peer-names-0-unstable-2021-12-10
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- wg-friendly-peer-names
- cfs-zen-tweaks
- audio-mirroring

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- wg-friendly-peer-names
- cfs-zen-tweaks
- audio-mirroring

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wg-friendly-peer-names
