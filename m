From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgadmin4: 6.11 -> 6.12
Date: Sat, 06 Aug 2022 13:01:13 +0000
Message-ID: <185412.patch.629b18292cfb@nixpkgs.nixlore.dev>
In-Reply-To: <185412@nixpkgs.nixlore.dev>
References: <185412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185412/commits/629b18292cfbed749b08da3086c595d31a9cb22c
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/tools/admin/pgadmin/default.nix          |    6 +-
 .../tools/admin/pgadmin/expose-setup.py.patch |   61 +-
 pkgs/tools/admin/pgadmin/package.json         |   10 +-
 pkgs/tools/admin/pgadmin/yarn.lock            | 1255 +++++++++--------
 pkgs/tools/admin/pgadmin/yarn.nix             | 1154 ++++++++-------
 5 files changed, 1397 insertions(+), 1089 deletions(-)

[nixlore: this patch is 276545 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
diff --git a/pkgs/tools/admin/pgadmin/expose-setup.py.patch b/pkgs/tools/admin/pgadmin/expose-setup.py.patch
diff --git a/pkgs/tools/admin/pgadmin/package.json b/pkgs/tools/admin/pgadmin/package.json
diff --git a/pkgs/tools/admin/pgadmin/yarn.lock b/pkgs/tools/admin/pgadmin/yarn.lock
diff --git a/pkgs/tools/admin/pgadmin/yarn.nix b/pkgs/tools/admin/pgadmin/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/629b18292cfbed749b08da3086c595d31a9cb22c.patch
