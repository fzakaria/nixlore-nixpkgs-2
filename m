From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ltris, ogre-next, snis-assets: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 14:57:51 +0000
Message-ID: <601775.c7674538238@nixpkgs.nixlore.dev>
In-Reply-To: <601775@nixpkgs.nixlore.dev>
References: <601775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601775#issuecomment-7674538238
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601775`
Commit: [`48175a71fa3a05a06ea5ca86064239e08d6e02cf`](https://github.com/NixOS/nixpkgs/commit/48175a71fa3a05a06ea5ca86064239e08d6e02cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48175a71fa3a05a06ea5ca86064239e08d6e02cf..pull/601775/head))
Merge: [`244bc2293c012a0ce839ccfa63f1af155e70881d`](https://github.com/NixOS/nixpkgs/commit/244bc2293c012a0ce839ccfa63f1af155e70881d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49122478311/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/04kbsc547l7f8kz37r6nfppv3ar6w2zf-ogre-next-3.0.0 \
  /nix/store/09aqy6xjh3kwk2ndsy9yav2zks34197n-ltris-2.0.4 \
  /nix/store/sda7hajxlbnvwfrfyh4ps938ydhggj9w-stuntrally-3.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hk1ks6rylzxy7pchkj9lnnh8qqxa1bjg-ltris-2.0.4 \
  /nix/store/86j378qnicw2rrqvyl58rr25nnaj0p91-ogre-next-3.0.0 \
  /nix/store/gyvjfhans22ry1fwpzwqbnh3y2nk6z8p-stuntrally-3.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1h4cry8caij0hc289dx0bmmwawy601s3-ogre-next-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ogre-next
- stuntrally
- ltris

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- ogre-next
- stuntrally
- ltris

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ogre-next
