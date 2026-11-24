From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-compose-parser: 1.1.0 -> 1.5.0
Date: Tue, 24 Nov 2026 07:08:07 +0000
Message-ID: <592025.c7124655303@nixpkgs.nixlore.dev>
In-Reply-To: <592025@nixpkgs.nixlore.dev>
References: <592025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592025#issuecomment-7124655303
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124070807.tMUuQ_7-74LBAF4ZGpWiLJ2CIiYfGXX6gfMNR_9UH6o@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592025`
Commit: [`37a6b02be79751fa68c74927922e2ad561927c58`](https://github.com/NixOS/nixpkgs/commit/37a6b02be79751fa68c74927922e2ad561927c58) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/37a6b02be79751fa68c74927922e2ad561927c58..pull/592025/head))
Merge: [`0a29037b5cf59550dac23bd62686e67dd1eafa44`](https://github.com/NixOS/nixpkgs/commit/0a29037b5cf59550dac23bd62686e67dd1eafa44)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45344512103/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r3mvs8wgjsmyrhz7r2skm8b7p6fbymw8-balena-cli-25.2.15 \
  /nix/store/pvpy9i1sb17crshchpxh78q6c8calmlj-balena-compose-parser-1.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fdllp0k66b3m014fqw5229byzycbr3nf-balena-cli-25.2.15 \
  /nix/store/kkj1f371x13yz8ji32qic69491pgibc4-balena-compose-parser-1.3.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/480wv3865ng9ws3kbawwy6fjhy5705py-balena-cli-25.2.15 \
  /nix/store/01crnm7jd8qnbw6m07k5xn45gcjbhrh3-balena-compose-parser-1.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- balena-compose-parser
- balena-cli

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- balena-compose-parser
- balena-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- balena-cli
- balena-compose-parser
