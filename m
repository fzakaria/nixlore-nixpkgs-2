From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] miniupnpd: 2.3.10 -> 2.3.12
Date: Sun, 13 Dec 2026 22:33:05 +0000
Message-ID: <601946.c7681740543@nixpkgs.nixlore.dev>
In-Reply-To: <601946@nixpkgs.nixlore.dev>
References: <601946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601946#issuecomment-7681740543
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601946 --tests`
Commit: [`c0c66915fc02861d312f5623b2ea205d4c1555b0`](https://github.com/NixOS/nixpkgs/commit/c0c66915fc02861d312f5623b2ea205d4c1555b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0c66915fc02861d312f5623b2ea205d4c1555b0..pull/601946/head))
Merge: [`b3e1ca803cd5066271c7c50320861f566cd3a543`](https://github.com/NixOS/nixpkgs/commit/b3e1ca803cd5066271c7c50320861f566cd3a543)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/49172212850/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/3blh71f8vnnqjw57pzmhivhdwdmhbwv3-miniupnpd-2.3.12 \
  /nix/store/d4bmr65vhi9lsj72ssanc7s1kvvdyhy3-vm-test-run-upnp \
  /nix/store/ij41ncd5cghd8h8czzqfd3xm9jbnbpbp-miniupnpd-2.3.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/nvl5xb388jp23hdvx0k9byj9pazrgsrw-miniupnpd-2.3.12 \
  /nix/store/fkdy5ch9pds3pwivwqc3jjn04bpzljwg-miniupnpd-2.3.12
```
---
### `x86_64-linux`
:x: 2 packages failed to build:

- miniupnpd.tests.bittorrent-integration (miniupnpd-nftables.tests.bittorrent-integration)
- miniupnpd.tests.upnp.iptables (miniupnpd-nftables.tests.upnp.iptables)
:white_check_mark: 1 test built:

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
- miniupnpd.tests.upnp.nftables (miniupnpd-nftables.tests.upnp.nftables)
- miniupnpd.tests.upnp.iptables (miniupnpd-nftables.tests.upnp.iptables)
