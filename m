From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temporal_tables: 1.2.0 -> git-3ce22da
Date: Wed, 04 Jan 2023 18:14:51 +0000
Message-ID: <209072.patch.70c759ae2bcf@nixpkgs.nixlore.dev>
In-Reply-To: <209072@nixpkgs.nixlore.dev>
References: <209072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209072/commits/70c759ae2bcf5fd2dc52df0beeea188a8040e07f
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 1.2.0 was released in 2017, and there have been no releases since then.  However, commit 3ce22da adds support for postgres version 13.
---
 pkgs/servers/sql/postgresql/ext/temporal_tables.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/temporal_tables.nix b/pkgs/servers/sql/postgresql/ext/temporal_tables.nix
index 66b8b10e8783..3b1e7e4028e8 100644
--- a/pkgs/servers/sql/postgresql/ext/temporal_tables.nix
+++ b/pkgs/servers/sql/postgresql/ext/temporal_tables.nix
@@ -2,15 +2,15 @@
 
 stdenv.mkDerivation rec {
   pname = "temporal_tables";
-  version = "1.2.0";
+  version = "git-3ce22da";
 
   buildInputs = [ postgresql ];
 
   src = fetchFromGitHub {
     owner  = "mlt";
     repo   = pname;
-    rev    = "6cc86eb03d618d6b9fc09ae523f1a1e5228d22b5";
-    sha256 = "0ykv37rm511n5955mbh9dcp7pgg88z1nwgszav7z6pziaj3nba8x";
+    rev    = "3ce22da51f2549e8f8b8fbf2850c63eb3a2f1fbb";
+    sha256 = "sha256-kmcl6vVHRZj2G5GijEyaZgDpZBDcdIUKzXv0rYYqUu4=";
   };
 
   installPhase = ''
