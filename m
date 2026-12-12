From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bfscripts, frr, uudeview, zfsnap: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:49:05 +0000
Message-ID: <601580.c7662279953@nixpkgs.nixlore.dev>
In-Reply-To: <601580@nixpkgs.nixlore.dev>
References: <601580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601580#issuecomment-7662279953
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601580`
Commit: [`3ea573f9a08a01aadbcf0a10a633f60014ee1eb9`](https://github.com/NixOS/nixpkgs/commit/3ea573f9a08a01aadbcf0a10a633f60014ee1eb9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ea573f9a08a01aadbcf0a10a633f60014ee1eb9..pull/601580/head))
Merge: [`cd3a9e1ff1f880cb7d6accb6b69ad2a42f38b9b1`](https://github.com/NixOS/nixpkgs/commit/cd3a9e1ff1f880cb7d6accb6b69ad2a42f38b9b1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49041785032/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2gvw9masl29lvwa54myfz2b0bmppx6g7-uudeview-0.5.20-unstable-2025-03-20 \
  /nix/store/vw93gk8l1lx6admk4yz4jy9vh5rvyddm-bfscripts-3.9.7-1-unstable-2025-06-27 \
  /nix/store/jzlc8029cwvc0iihvb0q0cxsa23pjij2-zfsnap-2.0.0-beta3 \
  /nix/store/5bmlc1jirqx800lr1152af5ngf92y0q9-frr-10.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l9w2dlc5iaj0g3xlpch79nwrm7vnapwy-uudeview-0.5.20-unstable-2025-03-20 \
  /nix/store/1rkilryfrkjzmngmkp2j3fcg2ghd3d3z-bfscripts-3.9.7-1-unstable-2025-06-27 \
  /nix/store/1xkmcd3d1jc1jjn4cprrylfn78dnpdai-frr-10.7.1 \
  /nix/store/88j3n63yhsdfyzv8j1c5danx5d24vkyw-zfsnap-2.0.0-beta3
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- frr
- zfsnap
- uudeview
- bfscripts

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- frr
- zfsnap
- uudeview
- bfscripts
