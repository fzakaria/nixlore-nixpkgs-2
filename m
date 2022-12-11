From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Sun, 11 Dec 2022 22:30:18 +0000
Message-ID: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!NOTE]
>
> Originally started by @Artturin, updated by @ConnorBaker and @wolfgangwalther.

This is a tracking issue to follow progress towards `__structuredAttrs` compatibility in Nixpkgs. This list is not exhaustive; please feel free to add or comment more issue or PRs you feel are related.

## Core

Things relating to adding support for `__structuredAttrs` to setup hooks or tooling used for ecosystems.

### Open

#### Issues

- NixOS/nixpkgs#237216
- NixOS/nixpkgs#306953
- NixOS/nixpkgs#323126
- NixOS/nixpkgs#415892
- NixOS/nixpkgs#422989
- NixOS/nixpkgs#427273
- #526275

#### PRs

- NixOS/nixpkgs#263773
- NixOS/nixpkgs#335110
- NixOS/nixpkgs#442017
- #519903
- #526277

#### TODO

- [ ] Make `$stdenv/setup` work with structuredAttrs in:
  https://github.com/NixOS/nixpkgs/blob/d225878f0f482617b5388450932ade6ec6927149/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch#L53
- [ ] Make `$stdenv/setup` work with structuredAttrs in:
  https://github.com/NixOS/nixpkgs/blob/d225878f0f482617b5388450932ade6ec6927149/pkgs/build-support/docker/default.nix#L1170-L1171
- [ ] Make output of `getAllOutputNames` consistent with and without structuredAttrs. Related: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2217378228 - careful about https://github.com/NixOS/nixpkgs/pull/425773#discussion_r2225043252.

### Done

#### Issues

##### Nix

- https://github.com/NixOS/nix/issues/7429

##### Nixpkgs

- NixOS/nixpkgs#114044
- NixOS/nixpkgs#213641
- NixOS/nixpkgs#225740
- NixOS/nixpkgs#240753
- NixOS/nixpkgs#289037
- NixOS/nixpkgs#321005
- NixOS/nixpkgs#334705
- NixOS/nixpkgs#425323
- NixOS/nixpkgs#510434

#### PRs

##### Nix

- https://github.com/NixOS/nix/pull/4770

##### Nixpkgs

- NixOS/nixpkgs#65686
- NixOS/nixpkgs#72074
- NixOS/nixpkgs#76674
- NixOS/nixpkgs#76732
- NixOS/nixpkgs#84551
- NixOS/nixpkgs#85042
- NixOS/nixpkgs#175649
- NixOS/nixpkgs#205944
- NixOS/nixpkgs#214937
- NixOS/nixpkgs#215173
- NixOS/nixpkgs#217206
- NixOS/nixpkgs#217962
- NixOS/nixpkgs#224553
- NixOS/nixpkgs#225787
- NixOS/nixpkgs#225929
- NixOS/nixpkgs#240759
- NixOS/nixpkgs#257919
- NixOS/nixpkgs#264381
- NixOS/nixpkgs#272752
- NixOS/nixpkgs#299622
- NixOS/nixpkgs#302926
- NixOS/nixpkgs#313005
- NixOS/nixpkgs#318614
- NixOS/nixpkgs#334973
- NixOS/nixpkgs#335666
- NixOS/nixpkgs#336042
- NixOS/nixpkgs#339117
- NixOS/nixpkgs#340592
- NixOS/nixpkgs#340858
- NixOS/nixpkgs#340862
- NixOS/nixpkgs#347194
- NixOS/nixpkgs#351734
- NixOS/nixpkgs#352709
- NixOS/nixpkgs#352976
- NixOS/nixpkgs#353131
- NixOS/nixpkgs#353142
- NixOS/nixpkgs#354535
- NixOS/nixpkgs#355953
- NixOS/nixpkgs#357052
- NixOS/nixpkgs#357053
- NixOS/nixpkgs#357054
- NixOS/nixpkgs#358705
- NixOS/nixpkgs#359641
- NixOS/nixpkgs#360037
- NixOS/nixpkgs#360413
- NixOS/nixpkgs#360466
- NixOS/nixpkgs#361233
- NixOS/nixpkgs#371337
- NixOS/nixpkgs#387193
- NixOS/nixpkgs#388908
- NixOS/nixpkgs#392928
- NixOS/nixpkgs#425561
- NixOS/nixpkgs#425773
- NixOS/nixpkgs#462141
- NixOS/nixpkgs#464475
- NixOS/nixpkgs#509970
- NixOS/nixpkgs#510526

## Misc

Things related to `__structuredAttrs` of some note, like discussions or work suspended until better support for `__structuredAttrs` is implemented.

### Open

#### Issues

- NixOS/nixpkgs#217075

#### PRs

- NixOS/nixpkgs#300722
- NixOS/nixpkgs#335682
- NixOS/nixpkgs#336837

### Done

#### PRs

- NixOS/nixpkgs#17886
- NixOS/nixpkgs#214373
- NixOS/nixpkgs#233581
- NixOS/nixpkgs#237968
- NixOS/nixpkgs#265414
- NixOS/nixpkgs#287852
- NixOS/nixpkgs#374270
- NixOS/nixpkgs#386513
- NixOS/nixpkgs#403112
- NixOS/nixpkgs#416213
- NixOS/nixpkgs#424782
- NixOS/nixpkgs#513772

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205690
