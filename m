From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hercules, ifmetric, lc3tools: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 12:13:43 +0000
Message-ID: <601513.c7671982955@nixpkgs.nixlore.dev>
In-Reply-To: <601513@nixpkgs.nixlore.dev>
References: <601513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601513#issuecomment-7671982955
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601513`
Commit: [`ca7032aa920d978b514f46bfa8bbc88980e34e16`](https://github.com/NixOS/nixpkgs/commit/ca7032aa920d978b514f46bfa8bbc88980e34e16) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca7032aa920d978b514f46bfa8bbc88980e34e16..pull/601513/head))
Merge: [`4dafbc28c5e9629f59710e4e3abf2a79e9913a3b`](https://github.com/NixOS/nixpkgs/commit/4dafbc28c5e9629f59710e4e3abf2a79e9913a3b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49023352422/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m6y5ld9l456xg6wrwvdqph8brvy4g123-hercules-4.9.1 \
  /nix/store/k8yq9zhzi40v568hk7r79xm1pqk61mqb-lc3tools-0.12 \
  /nix/store/70dyav50kvmakbysjl1zl423inwida22-ifmetric-0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2dai7qj01188qfxgnvgxjc2l8imn4nwi-lc3tools-0.12 \
  /nix/store/jl1bgq6vswhjrd521hqd7hpa1jpkaj4v-ifmetric-0.3 \
  /nix/store/910y5h5qbfbp13ln43ghmhzsqd8n1vxy-hercules-4.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9j9m755dz1jwf1r4bdj3drnps83ca7gp-lc3tools-0.12 \
  /nix/store/nwjfz5s7c8jc4wykqllif2832yk2xz0f-hercules-4.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ifmetric
- hercules
- lc3tools

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- ifmetric
- hercules
- lc3tools

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- hercules
- lc3tools
