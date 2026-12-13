From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] besu, cgminer, gummi and 2 more: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 12:46:32 +0000
Message-ID: <601560.c7672443076@nixpkgs.nixlore.dev>
In-Reply-To: <601560@nixpkgs.nixlore.dev>
References: <601560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601560#issuecomment-7672443076
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213124632.i-b-irXNwXlKaXrsvS58cgkyR0shRzL48eGwnl5DPPg@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601560`
Commit: [`3899f6485c9d38fdd1b8c3de4960e5f6867699a7`](https://github.com/NixOS/nixpkgs/commit/3899f6485c9d38fdd1b8c3de4960e5f6867699a7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3899f6485c9d38fdd1b8c3de4960e5f6867699a7..pull/601560/head))
Merge: [`e6c27bb0ac36833c3a44cef2a56c4eeffeddffcb`](https://github.com/NixOS/nixpkgs/commit/e6c27bb0ac36833c3a44cef2a56c4eeffeddffcb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49040606018/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9qf6rbd4zj71k9dy6nq2a98sanxgqsxv-gummi-0.8.3 \
  /nix/store/6zp1z0h4vm72xkwfn9bagkqqz5r58zq0-helm-git-1.5.2 \
  /nix/store/f3n896npcx9rjhw9a578piy4j295fshx-cgminer-4.11.1 \
  /nix/store/cwyp11aqijnj6nn7pbhhpy6wsfbf3n48-qdigidoc-4.9.1 \
  /nix/store/ly9ci1ciqdm7yikkdwkvlf57dv4q5v2n-web-eid-app-2.10.0 \
  /nix/store/nbg8x5q1dmlcv1hlsyrlri868wh5530r-besu-24.1.2 \
  /nix/store/fz5v37vbg7n5rmfphf9llhkr2jcg703d-libisds-0.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bk6swx087wrb7y8zi4g42z9m3x7b1rxw-cgminer-4.11.1 \
  /nix/store/3iqkgilcx29vrqj9ixzkdfdh6a7v1hq0-libisds-0.11.2 \
  /nix/store/5yvzqwjs88pj4swv04pqd5w92q0ypf0c-gummi-0.8.3 \
  /nix/store/5pl73db92w932q00zdxicnaw6yshzh52-qdigidoc-4.9.1 \
  /nix/store/kp7qhd8iyg8k39c2zngfggxzll3vz365-helm-git-1.5.2 \
  /nix/store/i448idqjx9p0frh9s9cpy5kn2y8d7ssp-web-eid-app-2.10.0 \
  /nix/store/lhij1vq5lkzmpdcp6kvrk00hf8lxksv2-besu-24.1.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hpn88wmll3mjjszs6plr6klq4bqjvd0k-helm-git-1.5.2 \
  /nix/store/xdjq7g3dapqds28n5p40nfvbyly3d25b-besu-24.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- cgminer
- kubernetes-helmPlugins.helm-git
- libisds
- besu
- web-eid-app
- qdigidoc
- gummi

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- cgminer
- kubernetes-helmPlugins.helm-git
- libisds
- qdigidoc
- web-eid-app
- besu
- gummi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- besu
- kubernetes-helmPlugins.helm-git
