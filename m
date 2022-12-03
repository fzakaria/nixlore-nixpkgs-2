From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgamin4: 6.16 -> 6.17
Date: Sat, 03 Dec 2022 11:22:40 +0000
Message-ID: <204260.patch.87f13e014268@nixpkgs.nixlore.dev>
In-Reply-To: <204260@nixpkgs.nixlore.dev>
References: <204260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204260/commits/87f13e014268d469503d76a77ac7da6862b232b3
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2022-4223.

https://www.pgadmin.org/docs/pgadmin4/development/release_notes_6_17.html
---
 pkgs/tools/admin/pgadmin/default.nix  |    4 +-
 pkgs/tools/admin/pgadmin/package.json |   17 +-
 pkgs/tools/admin/pgadmin/yarn.lock    | 6290 +++++++++++--------------
 pkgs/tools/admin/pgadmin/yarn.nix     | 5160 ++++++++------------
 4 files changed, 4719 insertions(+), 6752 deletions(-)

[nixlore: this patch is 922386 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
diff --git a/pkgs/tools/admin/pgadmin/package.json b/pkgs/tools/admin/pgadmin/package.json
diff --git a/pkgs/tools/admin/pgadmin/yarn.lock b/pkgs/tools/admin/pgadmin/yarn.lock
diff --git a/pkgs/tools/admin/pgadmin/yarn.nix b/pkgs/tools/admin/pgadmin/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/87f13e014268d469503d76a77ac7da6862b232b3.patch
