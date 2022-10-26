From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SQLite CVE-2022-35737
Date: Wed, 26 Oct 2022 09:56:14 +0000
Message-ID: <197877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197877
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Vulnerability disclosed

> SQLite 1.0.12 through 3.39.x before 3.39.2 sometimes allows an array-bounds overflow if billions of bytes are used in a string argument to a C API.

CVE: https://nvd.nist.gov/vuln/detail/CVE-2022-35737
Writeup: https://blog.trailofbits.com/2022/10/25/sqlite-vulnerability-july-2022-library-api/

#### Branches affected

You can check whether a nixpkgs branch/fork is affected by referencing the version in `pkgs/development/libraries/sqlite/default.nix`.

At time of writing,
~~nixos-22.05 appears vulnerable: `version = "3.38.5";`~~ False alarm, missed a patch file on 22.05. This is resolved.
nixos-unstable does not appear vulnerable: `version = "3.39.3";`


#### Maintainer notif
@edolstra @np

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197877
