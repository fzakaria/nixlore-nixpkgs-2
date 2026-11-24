From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcat-unwrapped: 0.6.8 -> 0.7.0
Date: Tue, 24 Nov 2026 07:39:57 +0000
Message-ID: <591905.c7125236673@nixpkgs.nixlore.dev>
In-Reply-To: <591905@nixpkgs.nixlore.dev>
References: <591905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591905#issuecomment-7125236673
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124073957.GxDC1kexqBaA4ZyYfcg7srnEtrKaBHNdnZ4aj32EmPs@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591905`
Commit: [`d7d9126f4f133a7440c62c1184f83c1838ca42e4`](https://github.com/NixOS/nixpkgs/commit/d7d9126f4f133a7440c62c1184f83c1838ca42e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d7d9126f4f133a7440c62c1184f83c1838ca42e4..pull/591905/head))
Merge: [`fb7012ee2e12675ce429a2a91ae283414453b39f`](https://github.com/NixOS/nixpkgs/commit/fb7012ee2e12675ce429a2a91ae283414453b39f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45347226620/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r75p4pbml71ps3jclmxfn32bmrhdy9v8-mcat \
  /nix/store/li2xwaj88s9adx1d58bxyvhfzjxi5r1s-mcat-unwrapped-0.6.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mgmw9rv4sczkvcp9y79kyjj210116qg5-mcat-unwrapped-0.6.9 \
  /nix/store/wkpdz6573kw5nhgbzl5jkhvp763z5fvp-mcat
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/swf5rs0f8sva8q650aimw960nkhsmi9m-mcat \
  /nix/store/7ws1f6ix0vf8ph0k8a3ibf2h943glds1-mcat-unwrapped-0.6.9
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mcat-unwrapped
- mcat

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mcat-unwrapped
- mcat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- mcat
- mcat-unwrapped
