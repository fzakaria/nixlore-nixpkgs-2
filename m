From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miller: 6.22.0 -> 6.24.0
Date: Tue, 24 Nov 2026 07:26:58 +0000
Message-ID: <591927.c7125003372@nixpkgs.nixlore.dev>
In-Reply-To: <591927@nixpkgs.nixlore.dev>
References: <591927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591927#issuecomment-7125003372
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124072658.X1SQbM0I6UlRG9cBaVYb57B7_NCR8HuPEdv4e16vxTA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591927`
Commit: [`6fbeca4a7ffaa45e96763228c7e7373b71bd9a03`](https://github.com/NixOS/nixpkgs/commit/6fbeca4a7ffaa45e96763228c7e7373b71bd9a03) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6fbeca4a7ffaa45e96763228c7e7373b71bd9a03..pull/591927/head))
Merge: [`478434a4bbbe18786108c7c27ebb4df010a481ce`](https://github.com/NixOS/nixpkgs/commit/478434a4bbbe18786108c7c27ebb4df010a481ce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45346829437/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kmb8lwd222sr194y3wh99n89rzah6z9n-miller-6.23.0-man \
  /nix/store/9lfin7wcwwkdmfqb8hmmrzabc00s13rf-miller-6.23.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b53r3cv8bjs944xnx70x0cw1kqmy3ix4-miller-6.23.0-man \
  /nix/store/hn9lr6326lyf4a2vbj2kxc5gx76v38zp-miller-6.23.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6hkj04zrs2nlp4czqz1r34gj3ya4ynzi-miller-6.23.0 \
  /nix/store/l2i00f7qrji3hhfln4jwkjdh25g4vrci-miller-6.23.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miller

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- miller

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- miller
