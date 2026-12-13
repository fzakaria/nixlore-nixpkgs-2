From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cbmc, foremost, mucommander: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 15:01:40 +0000
Message-ID: <601779.c7674600684@nixpkgs.nixlore.dev>
In-Reply-To: <601779@nixpkgs.nixlore.dev>
References: <601779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601779#issuecomment-7674600684
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601779`
Commit: [`a9031513c70caad83ffe20ba0c44f9ce3e36d022`](https://github.com/NixOS/nixpkgs/commit/a9031513c70caad83ffe20ba0c44f9ce3e36d022) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9031513c70caad83ffe20ba0c44f9ce3e36d022..pull/601779/head))
Merge: [`52fc55d89b1e481e811e0214222b4010d8337a56`](https://github.com/NixOS/nixpkgs/commit/52fc55d89b1e481e811e0214222b4010d8337a56)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49122740076/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q4wsi9kxavdpvxmyzlp4i6089g969nr7-cbmc-6.11.0 \
  /nix/store/vg922zz42r8hsqzxqwyb3dgyf641df7i-mucommander-1.5.2-1 \
  /nix/store/29kh8fwn7qr9xnmga3acfmmypyfjn0r8-foremost-1.5.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lir3qkf4zwvga4k04d0wdx4dsc0a77vf-cbmc-6.11.0 \
  /nix/store/vhkcccn5d98k4022ikvbwj9kpyi73js2-mucommander-1.5.2-1 \
  /nix/store/00672fm1239pv1nq78qvpil4gi0m2y6j-foremost-1.5.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a50x0m6samplz3wwy3njnr0ca7yb8xg7-cbmc-6.11.0 \
  /nix/store/3r6s94alvdc82mi2ib83m8vvvpnjzkgy-foremost-1.5.7
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- foremost
- cbmc
- mucommander

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- foremost
- cbmc
- mucommander

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- cbmc
- foremost
