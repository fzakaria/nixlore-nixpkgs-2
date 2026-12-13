From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] miniupnpd: 2.3.10 -> 2.3.12
Date: Sun, 13 Dec 2026 22:30:15 +0000
Message-ID: <601945.c7681697483@nixpkgs.nixlore.dev>
In-Reply-To: <601945@nixpkgs.nixlore.dev>
References: <601945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601945#issuecomment-7681697483
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601945 --tests`
Commit: [`0fc5d402d7a2dcf948735e463cb9167498cda8a8`](https://github.com/NixOS/nixpkgs/commit/0fc5d402d7a2dcf948735e463cb9167498cda8a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0fc5d402d7a2dcf948735e463cb9167498cda8a8..pull/601945/head))
Merge: [`43130e63c8563d9ab28567d29572e9fb0d6d3a5e`](https://github.com/NixOS/nixpkgs/commit/43130e63c8563d9ab28567d29572e9fb0d6d3a5e)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/49172178256/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/rljpjjrb9ziy317kfa9p0x8cyv2apjga-miniupnpd-2.3.12 \
  /nix/store/wi6cvvdzr7wz7lvh8mh0dls4n6y3rilq-miniupnpd-2.3.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/z2v9dki4jpph9zwjnjnmj0pzlpkfhlpw-miniupnpd-2.3.12 \
  /nix/store/ygv3wzz5kdbkhyarh9ba7ss6isx82ssk-miniupnpd-2.3.12
```
---
### `x86_64-linux`
:x: 3 packages failed to build:

- miniupnpd.tests.bittorrent-integration (miniupnpd-nftables.tests.bittorrent-integration)
- miniupnpd.tests.upnp.iptables (miniupnpd-nftables.tests.upnp.iptables)
- miniupnpd.tests.upnp.nftables (miniupnpd-nftables.tests.upnp.nftables)
:white_check_mark: 2 packages built:

- miniupnpd-nftables
- miniupnpd

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- miniupnpd-nftables
- miniupnpd
:grey_question: 3 packages not supported on this runner:

- miniupnpd.tests.bittorrent-integration (miniupnpd-nftables.tests.bittorrent-integration)
- miniupnpd.tests.upnp.iptables (miniupnpd-nftables.tests.upnp.iptables)
- miniupnpd.tests.upnp.nftables (miniupnpd-nftables.tests.upnp.nftables)
