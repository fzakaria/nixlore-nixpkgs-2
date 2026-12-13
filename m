From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cuetools, shntool, uqm: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 11:56:58 +0000
Message-ID: <601511.c7671750905@nixpkgs.nixlore.dev>
In-Reply-To: <601511@nixpkgs.nixlore.dev>
References: <601511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601511#issuecomment-7671750905
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601511`
Commit: [`c87f86473f7bda6688440a81e701daf38f60fd4c`](https://github.com/NixOS/nixpkgs/commit/c87f86473f7bda6688440a81e701daf38f60fd4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c87f86473f7bda6688440a81e701daf38f60fd4c..pull/601511/head))
Merge: [`e8a0a545d3dbb08cb803c6525a4f6eb48573c075`](https://github.com/NixOS/nixpkgs/commit/e8a0a545d3dbb08cb803c6525a4f6eb48573c075)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49023225149/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x0p546lvqlfiv2ps75kl15y76k9wgzhs-cuetools-1.4.1 \
  /nix/store/yzs1k86an7kv3x48ddriz3mzavpj1wjh-uqm-0.8.0 \
  /nix/store/5g4gq9sc1sqcl9vilnx59axicl37slv4-shntool-3.0.10+git20130108.4ca41f4-1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m9ncbyp4j6vm5smi1fhprb3zrj8kdnkm-shntool-3.0.10+git20130108.4ca41f4-1 \
  /nix/store/xwcfmsv1zbln5z4yhfaqs4ji3qcwlknj-cuetools-1.4.1 \
  /nix/store/1zf6cih6g4jw54v2wrpwc06m8ayv9kfb-uqm-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nf9md5lkbahvkqhnw6p4rxh9rz5sbd8g-cuetools-1.4.1 \
  /nix/store/42kc72yklx97qfs7zbcy8jgnj8s2hn5x-shntool-3.0.10+git20130108.4ca41f4-1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- shntool
- cuetools
- uqm

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- shntool
- cuetools
- uqm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- cuetools
- shntool
