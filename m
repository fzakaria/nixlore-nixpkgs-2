From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alps: 1 -> 1.3.1
Date: Sat, 12 Dec 2026 19:49:13 +0000
Message-ID: <601410.c7658665815@nixpkgs.nixlore.dev>
In-Reply-To: <601410@nixpkgs.nixlore.dev>
References: <601410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601410#issuecomment-7658665815
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601410 -a nixosTests.alps`
Commit: [`7330248cd591dd2246b89f25928ab98b9e7bdabf`](https://github.com/NixOS/nixpkgs/commit/7330248cd591dd2246b89f25928ab98b9e7bdabf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7330248cd591dd2246b89f25928ab98b9e7bdabf..pull/601410/head))
Merge: [`7783182aa96b98470a2b9d16635324b47bd308c5`](https://github.com/NixOS/nixpkgs/commit/7783182aa96b98470a2b9d16635324b47bd308c5)

Triggered by @hmenke (1903556)
Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/49018020003/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/s5nca5vfmwvkyy8ds2rifal0aibcpdvn-vm-test-run-alps \
  /nix/store/r47plm98ybdm3796nwywliw0cni2jy8f-alps-1.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/lb58b08mdnnfm512485czal6bvgplggl-alps-1.3.1
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- nixosTests.alps
:white_check_mark: 1 package built:

- alps

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- alps
:grey_question: 1 package not supported on this runner:

- nixosTests.alps
