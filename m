From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] eaglemode, ejabberd, iio-oscilloscope, pipeline: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 12:50:40 +0000
Message-ID: <601561.c7672501058@nixpkgs.nixlore.dev>
In-Reply-To: <601561@nixpkgs.nixlore.dev>
References: <601561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601561#issuecomment-7672501058
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601561`
Commit: [`386e9091de4c9232a1bac051353cd1bb5ffa47cb`](https://github.com/NixOS/nixpkgs/commit/386e9091de4c9232a1bac051353cd1bb5ffa47cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/386e9091de4c9232a1bac051353cd1bb5ffa47cb..pull/601561/head))
Merge: [`2d942cb92168a75cd0b3cdf235e7f40c4429fbf8`](https://github.com/NixOS/nixpkgs/commit/2d942cb92168a75cd0b3cdf235e7f40c4429fbf8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49040724744/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c1gs8phaqa6v0c9l35crqibq86zcf4jc-ejabberd-26.09 \
  /nix/store/26hs12m7ib2ii722690s53ydnp2j7jx3-iio-oscilloscope-0.18 \
  /nix/store/ky79p8yc494wjfsayfrfmdchrr1v5hjn-pipeline-4.1.3 \
  /nix/store/s994mpf7wmz0dw7sszrl5kz9lhm6cv8p-eaglemode-0.96.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/10f5qr25fmqcdh68z8vk3gdgigch902z-pipeline-4.1.3 \
  /nix/store/4brn2djh444fchcrpbdzis9npbbp7d8v-iio-oscilloscope-0.18 \
  /nix/store/f13yzkhyndrp14l2axb9yp1n5sljcf0l-eaglemode-0.96.3 \
  /nix/store/s7xajhj6bhn8awiwbg924kc68fas9p0n-ejabberd-26.09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0hm06ms8gykfdiskian80i2pclhbawys-iio-oscilloscope-0.18
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- iio-oscilloscope
- eaglemode
- ejabberd
- pipeline

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- iio-oscilloscope
- eaglemode
- ejabberd
- pipeline

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- iio-oscilloscope
