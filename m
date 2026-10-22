From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-core: 23.2.10.0 -> 23.2.13.1
Date: Thu, 22 Oct 2026 17:07:54 +0000
Message-ID: <563596.c6346595626@nixpkgs.nixlore.dev>
In-Reply-To: <563596@nixpkgs.nixlore.dev>
References: <563596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563596#issuecomment-6346595626
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022170754.FsF5PBre3bgZ4LZkIIAwgw8ikQUJc3kD_u6SDrnsCe8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563596`
Commit: [`6bcfcf13f7d124384553b1f711c48c7fd487233a`](https://github.com/NixOS/nixpkgs/commit/6bcfcf13f7d124384553b1f711c48c7fd487233a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6bcfcf13f7d124384553b1f711c48c7fd487233a..pull/563596/head))
Merge: [`3f36a8042a8d432d2b5938f35aa0546a9471a6c2`](https://github.com/NixOS/nixpkgs/commit/3f36a8042a8d432d2b5938f35aa0546a9471a6c2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39812995459/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mazj54gpkca35qsb55k8gpcqp4fja783-particl-core-23.2.12.0 \
  /nix/store/fkrdrzcbkd2hpj1x99dr09zq3ax1b7vr-basicswap-0.19.0-dist \
  /nix/store/6nnj5b24w0jd61s36z0nzv30q7wwvx47-basicswap-0.19.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a25sr0mll7abs06rql3vp4lxwjaaar4m-particl-core-23.2.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- particl-core
- basicswap

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- particl-core
