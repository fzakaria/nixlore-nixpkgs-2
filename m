From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] firebird: 4.0.0-rc1 -> 4.0.0
Date: Sun, 23 May 2021 12:21:45 +0000
Message-ID: <124147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124147
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firebird: update version from 4.0.0-rc1 to 4.0.0

nixos/firebird:
* updated package from firebirdSuper to firebird.
* #26256: migrated /var/db/firebird to /var/lib/firebird.
* fix security{2,3,4}.fdb path error

Note: Firebird package was broken for a long period and I fixed it (on another PR only recently). So I expect there is nobody using this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124147
base-commit: 417fa1d803b1de84e9de0e8c17d46eed06d7b363
