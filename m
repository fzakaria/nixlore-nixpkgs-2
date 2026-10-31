From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhdhomerun: 20250506 -> 20261212
Date: Sat, 31 Oct 2026 09:28:35 +0000
Message-ID: <501936.c6541697400@nixpkgs.nixlore.dev>
In-Reply-To: <501936@nixpkgs.nixlore.dev>
References: <501936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501936#issuecomment-6541697400
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031092835.8ylwPmBxVOTvmMRcug2G0awsolYVUn5dwbObsmV208s@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 501936 --eval local`
Commit: [`ad2de2f68864057badc021c9cfa9351c53df6ec3`](https://github.com/NixOS/nixpkgs/commit/ad2de2f68864057badc021c9cfa9351c53df6ec3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad2de2f68864057badc021c9cfa9351c53df6ec3..pull/501936/head))
Merge: [`667a24ab9e8b8cf83a4392a1d2ae2e87c60ad29f`](https://github.com/NixOS/nixpkgs/commit/667a24ab9e8b8cf83a4392a1d2ae2e87c60ad29f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41185852441/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lxw7yviyf2h047lax8y4bvn3rmp798hz-libhdhomerun-20260326 \
  /nix/store/af4gxf5sf095c2ihj2bh0icipfxcd08r-kodi-pvr-hdhomerun-21.0.2 \
  /nix/store/948j6cgipjxc1fg7xkg5b2ri3iyk63zv-mythtv-35.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mgw52vlzqnf79gqn3cyrg0jazirha1zm-kodi-pvr-hdhomerun-21.0.2 \
  /nix/store/a4zqinxx823wc4ysbfzhmg37m215nzy0-mythtv-35.0 \
  /nix/store/lwai48l9fagfh5wphn1clhhrmp6i1f0b-libhdhomerun-20260326
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8lxm19s5900gg2w4d4iliqaz0rggfffq-libhdhomerun-20260326
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libhdhomerun
- mythtv
- kodiPackages.pvr-hdhomerun

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libhdhomerun
- mythtv
- kodiPackages.pvr-hdhomerun

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libhdhomerun
