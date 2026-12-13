From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dino, extract_url, semver-tool: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 12:09:17 +0000
Message-ID: <601516.c7671920469@nixpkgs.nixlore.dev>
In-Reply-To: <601516@nixpkgs.nixlore.dev>
References: <601516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601516#issuecomment-7671920469
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601516`
Commit: [`ba29cecf2390d3d66e65ef5f173f2f6d87e50455`](https://github.com/NixOS/nixpkgs/commit/ba29cecf2390d3d66e65ef5f173f2f6d87e50455) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba29cecf2390d3d66e65ef5f173f2f6d87e50455..pull/601516/head))
Merge: [`491d0ecbf03e31c00af7f5ecc5406b47f1a77e84`](https://github.com/NixOS/nixpkgs/commit/491d0ecbf03e31c00af7f5ecc5406b47f1a77e84)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49023477962/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f5r6hc2s5w2dfgr9jkzxy7l4rh5zid7l-extract_url-1.6.2 \
  /nix/store/g14nd0cpq84q6kpb3pfb4bg6ca3qzn1l-tmuxplugin-urlview-0-unstable-2016-01-06 \
  /nix/store/85jqxd49zab9d6ard5npacwjb58wyihi-semver-tool-3.4.0 \
  /nix/store/zqz11q3b6ryimqvbxw6494qvd5dy1z8q-dino-0.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ld03y2xjkmyaym18pjdg9y6j2zqn0k6m-tmuxplugin-urlview-0-unstable-2016-01-06 \
  /nix/store/2ys8jrp6vjmj20srj7xb5s1xc3j1fcgj-semver-tool-3.4.0 \
  /nix/store/l6nb9symj4s31idxli3gdlml0vrwwja8-dino-0.5.1 \
  /nix/store/ivc820q7gypawfcri17dnygz0bnws9d6-extract_url-1.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3x1lk3711nicz231ddlqy1by3a29pdhx-extract_url-1.6.2 \
  /nix/store/a3lnkgnxfc59wjzrc4ja9ckbrj8q31ck-semver-tool-3.4.0 \
  /nix/store/bw7ir17lllw282qfjbp83n8jc9ffag1q-tmuxplugin-urlview-0-unstable-2016-01-06
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- semver-tool
- extract_url
- tmuxPlugins.urlview
- dino

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- extract_url
- tmuxPlugins.urlview
- semver-tool
- dino

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- extract_url
- semver-tool
- tmuxPlugins.urlview
