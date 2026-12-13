From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bupc, ovh-ttyrec, shab: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 11:40:55 +0000
Message-ID: <601505.c7671532003@nixpkgs.nixlore.dev>
In-Reply-To: <601505@nixpkgs.nixlore.dev>
References: <601505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601505#issuecomment-7671532003
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601505`
Commit: [`d055a172933050e82bb60e6a78c942ec94028717`](https://github.com/NixOS/nixpkgs/commit/d055a172933050e82bb60e6a78c942ec94028717) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d055a172933050e82bb60e6a78c942ec94028717..pull/601505/head))
Merge: [`46514856f69719f55dbe938b98cd3ae2035df37a`](https://github.com/NixOS/nixpkgs/commit/46514856f69719f55dbe938b98cd3ae2035df37a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49022838869/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5jdl7c67mwyf1djp28yx95gw09mhi5gq-berkeley_upc-2022.10.0 \
  /nix/store/r0wmmq5m9s9qy74760gzzchlqnq5yyn3-ovh-ttyrec-1.2.0.1 \
  /nix/store/506dx2km4xkkcv63bp77r80ykc4j7ds5-shab-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jw1viirprqvk492xxhfck7vr88nlyw66-shab-1.0.0 \
  /nix/store/1xyklb6vb9dvxzzd9hg79jcbhw5ggjsz-berkeley_upc-2022.10.0 \
  /nix/store/kl1x387j5s4gm0bv9m6xvf6mc5aab07g-ovh-ttyrec-1.2.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/llc8hjpmdci0cimh4j4ppp43w9nijlw2-ovh-ttyrec-1.2.0.1 \
  /nix/store/vs5mf7xw6lrh7vdwyzhf7xvw847spfx4-shab-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- bupc
- ovh-ttyrec
- shab

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- shab
- bupc
- ovh-ttyrec

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ovh-ttyrec
- shab
