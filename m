From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluez-alsa, cmus: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 15:00:00 +0000
Message-ID: <601788.c7674573860@nixpkgs.nixlore.dev>
In-Reply-To: <601788@nixpkgs.nixlore.dev>
References: <601788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601788#issuecomment-7674573860
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601788`
Commit: [`5c1e6163b999e928200f67fe988a2c3d8bcf458a`](https://github.com/NixOS/nixpkgs/commit/5c1e6163b999e928200f67fe988a2c3d8bcf458a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c1e6163b999e928200f67fe988a2c3d8bcf458a..pull/601788/head))
Merge: [`c83e80c68697faf205f58e6ee65009fa350bdce2`](https://github.com/NixOS/nixpkgs/commit/c83e80c68697faf205f58e6ee65009fa350bdce2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49123536268/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/489x5810pvmhc9vclyh0b47ab81dzqnn-bluez-alsa-4.3.1 \
  /nix/store/85vb6ihp8044qahqy72p0inb82s44k81-cmus-2.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fq1vm4gdsmkjj30izghsmjhf3v0nxjs2-bluez-alsa-4.3.1 \
  /nix/store/2dkdsj0cai2lr2pbgspv9hgn6an35mqx-cmus-2.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w9w0wmx5nwl9p9aq2hrrlbbc950hybjk-cmus-2.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- bluez-alsa
- cmus

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- bluez-alsa
- cmus

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cmus
