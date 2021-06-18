From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pecan: apply the patch for SQLAlchemy 1.4.x
Date: Fri, 18 Jun 2021 14:55:09 +0000
Message-ID: <127362.c864097021@nixpkgs.nixlore.dev>
In-Reply-To: <127362@nixpkgs.nixlore.dev>
References: <127362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127362#issuecomment-864097021
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127362` at 042e3ffd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages skipped due to time constraints:

- bareos
- ceph (ceph-dev)
- ceph-client
- libceph
- qemu_full

  3 packages built successfully:

- python38Packages.WSME
- python38Packages.pecan
- python39Packages.pecan

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/pecan/default.nix:62:3:
```
   |
62 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pecan/default.nix:33:5:
```
   |
33 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 127362` at 6bbf6571 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages skipped due to time constraints:

- bareos
- ceph (ceph-dev)
- ceph-client
- libceph
- qemu_full
- sambaFull (samba4Full)

  3 packages built successfully:

- python38Packages.WSME
- python38Packages.pecan
- python39Packages.pecan

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/pecan/default.nix:62:3:
```
   |
62 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pecan/default.nix:33:5:
```
   |
33 |     (fetchpatch {
   |     ^
```
