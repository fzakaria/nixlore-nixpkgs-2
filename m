From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cygwin-dll-link: use getAllOutputNames in _linkDeps
Date: Sun, 13 Dec 2026 13:47:46 +0000
Message-ID: <601704.c7673442804@nixpkgs.nixlore.dev>
In-Reply-To: <601704@nixpkgs.nixlore.dev>
References: <601704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601704#issuecomment-7673442804
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601704`
Commit: [`36c5246c2b516643ffcacd297d24d3235989daf1`](https://github.com/NixOS/nixpkgs/commit/36c5246c2b516643ffcacd297d24d3235989daf1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/36c5246c2b516643ffcacd297d24d3235989daf1..pull/601704/head))
Merge: [`dfad1019633378c8415d12d8dde9d3d4e491bb7a`](https://github.com/NixOS/nixpkgs/commit/dfad1019633378c8415d12d8dde9d3d4e491bb7a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49095142941/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m0dl530n7rxm897cyyx4yvsbl9lrw8vb-cygwin-dll-link-hook
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gd7ysmzr9mr3sm7x518xlqajvpb6j421-cygwin-dll-link-hook
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3n0rlcvd8n9a92d219rpcm558jsxnghp-cygwin-dll-link-hook
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cygwin.cygwinDllLinkHook

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cygwin.cygwinDllLinkHook

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cygwin.cygwinDllLinkHook
