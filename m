From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] google-drive-ocamlfuse, syscall_limiter, treesheets, yeshup: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 13:11:32 +0000
Message-ID: <601585.c7672889379@nixpkgs.nixlore.dev>
In-Reply-To: <601585@nixpkgs.nixlore.dev>
References: <601585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601585#issuecomment-7672889379
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601585`
Commit: [`1c095d7acdcd4aa75c05338f2354cfb787d4b81a`](https://github.com/NixOS/nixpkgs/commit/1c095d7acdcd4aa75c05338f2354cfb787d4b81a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c095d7acdcd4aa75c05338f2354cfb787d4b81a..pull/601585/head))
Merge: [`9216c526b4db29599accce56b7b4c2afbce285c0`](https://github.com/NixOS/nixpkgs/commit/9216c526b4db29599accce56b7b4c2afbce285c0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49042135744/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7jw2j1cdk29vhgby5h23swz2rza7ijmy-treesheets-0-unstable-2025-07-01 \
  /nix/store/vsmsq9z637yrq9cbyp8ljmljl0nhdgvq-ocaml5.5.2-google-drive-ocamlfuse-0.9.0-man \
  /nix/store/cb2si0yznvn0igg1ccfzl31nvvf3nw2i-ocaml5.5.2-google-drive-ocamlfuse-0.9.0-dev \
  /nix/store/cjym2m9lyynh6yc82hhj4j6ldwddj37j-syscall_limiter-2017-01-23 \
  /nix/store/jylz763g9z8v100hyw3vy9cjlw14h85p-ocaml5.5.2-google-drive-ocamlfuse-0.9.0 \
  /nix/store/xn6lzawhxkiw53wymh1jzd387j0k0i9j-yeshup-0-unstable-2013-10-29 \
  /nix/store/7797sf4wkkbb5gw7w537k9hgdjxlypk6-ocaml5.5.2-google-drive-ocamlfuse-0.9.0-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/98rxqh9jz6jndryfpkd0wwr3i71i4957-ocaml5.5.2-google-drive-ocamlfuse-0.9.0-dev \
  /nix/store/iaapzw1i8nwnp2zg1hyiq1pjz5kybnga-ocaml5.5.2-google-drive-ocamlfuse-0.9.0 \
  /nix/store/s2ksplwd944v82zwxd3pda0s23wdzyy3-treesheets-0-unstable-2025-07-01 \
  /nix/store/ns6akchlf5d8mjk30mb5d6gvfy2bph1j-syscall_limiter-2017-01-23 \
  /nix/store/js7j8109z3bfabkysmqasgl2mna1xivd-ocaml5.5.2-google-drive-ocamlfuse-0.9.0-man \
  /nix/store/g9pl9aa4scm5sk1xvdvh5y6z1w0lfxpn-ocaml5.5.2-google-drive-ocamlfuse-0.9.0-doc \
  /nix/store/ciw4g2sra4rnm4z2j9cmy8m7cjw71g53-yeshup-0-unstable-2013-10-29
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kywqmj6lsjy2h44vwbpyy3vdgdgrr2ma-treesheets-0-unstable-2025-07-01
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- google-drive-ocamlfuse (ocamlPackages.google-drive-ocamlfuse, ocamlPackages_latest.google-drive-ocamlfuse)
- yeshup
- syscall_limiter
- treesheets

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- google-drive-ocamlfuse (ocamlPackages.google-drive-ocamlfuse, ocamlPackages_latest.google-drive-ocamlfuse)
- yeshup
- syscall_limiter
- treesheets

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- treesheets
