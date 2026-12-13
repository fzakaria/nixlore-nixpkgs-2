From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghidra-bin, git-octopus, kaldi, nixos-shell: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 08:32:20 +0000
Message-ID: <601280.c7669012079@nixpkgs.nixlore.dev>
In-Reply-To: <601280@nixpkgs.nixlore.dev>
References: <601280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601280#issuecomment-7669012079
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601280`
Commit: [`53bcdb2b402a2172bca3ddc254953fa48bd26c6f`](https://github.com/NixOS/nixpkgs/commit/53bcdb2b402a2172bca3ddc254953fa48bd26c6f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53bcdb2b402a2172bca3ddc254953fa48bd26c6f..pull/601280/head))
Merge: [`0e6e93dd03c2f3944c38609e02566aef68fc0274`](https://github.com/NixOS/nixpkgs/commit/0e6e93dd03c2f3944c38609e02566aef68fc0274)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48980277318/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z4j1wfhjdvj0slz3kljxwp38dvq33kfp-speech-to-phrase-1.4.3 \
  /nix/store/6arq21nj4zy6nvf6hp6lmvzzqqzq63ca-speech-to-phrase-1.4.3-dist \
  /nix/store/ggxn5pqhna4afd6iwyiqbna4mnckvyk7-nixos-shell-2.2.0 \
  /nix/store/l04mv6kv7gs0x0gnb26z9zm74ns79d8a-kaldi-0-unstable-2025-09-22 \
  /nix/store/hz27i82r69z50z7n36zicb6mhgkxddsz-ghidra-12.2 \
  /nix/store/q4v1dbrmq283vcm90i5hxm9gn6f660r8-git-octopus-1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8mnbhwv0j1fbkm6j31ka0frmgsv11ysj-git-octopus-1.4 \
  /nix/store/pqy4a9z6kf0a2gznfg466r4hx8clj6wb-ghidra-12.2 \
  /nix/store/fi8vc2h7sb84xiwv4q213gy30r8n05f8-kaldi-0-unstable-2025-09-22 \
  /nix/store/w6887wya7554fv7jgjadd3ca19nivpfd-nixos-shell-2.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b4q9jidi3wwh5lwvpqqqnzn98k060r56-git-octopus-1.4 \
  /nix/store/xhb04padi1xwishbfhh9zwkydxnf9jkc-kaldi-0-unstable-2025-09-22 \
  /nix/store/2ppza3d5kzn4mw4iiw2qhmdh3ki4r188-ghidra-12.2 \
  /nix/store/0a1hi92avf6j4qi38g9hhr5x1wg4mmp4-nixos-shell-2.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- kaldi
- git-octopus
- nixos-shell
- speech-to-phrase
- ghidra-bin

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- kaldi
- git-octopus
- nixos-shell
- ghidra-bin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- ghidra-bin
- git-octopus
- kaldi
- nixos-shell
