From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] freeradius: 3.2.10 -> 3.2.11
Date: Sun, 13 Dec 2026 15:30:14 +0000
Message-ID: <601891.c7675044957@nixpkgs.nixlore.dev>
In-Reply-To: <601891@nixpkgs.nixlore.dev>
References: <601891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601891#issuecomment-7675044957
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601891 --tests`
Commit: [`01d43e0256e59bc47f12a4cede3e23d68ddeb219`](https://github.com/NixOS/nixpkgs/commit/01d43e0256e59bc47f12a4cede3e23d68ddeb219) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01d43e0256e59bc47f12a4cede3e23d68ddeb219..pull/601891/head))
Merge: [`ac632aa1f5ba4665ac74d7866af38d5fb724425b`](https://github.com/NixOS/nixpkgs/commit/ac632aa1f5ba4665ac74d7866af38d5fb724425b)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/49127583577/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/bgzc6nhvamzk80hykbqrk5f96769w3im-freeradius-3.2.11 \
  /nix/store/y16hrxirxbpc9ydir804i2cmcll32m74-freeradius-3.2.11-dev \
  /nix/store/7njy4xsqxag38mxyx8ncqvmcgh8pxb9k-vm-test-run-eap-802.1x-with-secrets-in-stored-in-files-Networking-NetworkManager \
  /nix/store/3jsv3d3whwqxaf3laga9ix3m59dkj2ql-freeradius-3.2.11-man \
  /nix/store/6bv0flvm8619c58526xvs30a4rm29s0w-freeradius-3.2.11-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/ahmxc72zlxffk22n25l2dqq6j7yrrsyy-freeradius-3.2.11-dev \
  /nix/store/vr09dx8ahpd9mbfy78bp9zc8c1ffz5di-freeradius-3.2.11-man \
  /nix/store/ldpqhh48pcjyxq3n8by2h52wyms60wz1-freeradius-3.2.11 \
  /nix/store/xznjvzks2d10pi4sxliwmm01rcnv6lq0-freeradius-3.2.11-doc
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- freeradius.tests.eapFiles
:white_check_mark: 1 package built:

- freeradius

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- freeradius
:grey_question: 1 package not supported on this runner:

- freeradius.tests.eapFiles
