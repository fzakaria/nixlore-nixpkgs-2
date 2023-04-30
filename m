From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresqlPackages.pgroonga: 3.0.0 -> 3.0.1
Date: Sun, 30 Apr 2023 01:45:50 +0000
Message-ID: <229032.patch.cfbd436e248d@nixpkgs.nixlore.dev>
In-Reply-To: <229032@nixpkgs.nixlore.dev>
References: <229032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229032/commits/cfbd436e248d30c19b9e1030132e6f36d1b4a7c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pgroonga/pgroonga/releases/tag/3.0.1
---
 pkgs/servers/sql/postgresql/ext/pgroonga.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgroonga.nix b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
index 23d556e416f4..ee6b08ec518c 100644
--- a/pkgs/servers/sql/postgresql/ext/pgroonga.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "pgroonga";
-  version = "3.0.0";
+  version = "3.0.1";
 
   src = fetchurl {
     url = "https://packages.groonga.org/source/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-WMUtCuesMvJyLaF5CW6igbBUZzsBAWWw5eUmIJgrdyU=";
+    sha256 = "sha256-lsUtM6AM/AVjDGP9vSzj7Vxx+3+IS4cr7ctmU4C6Ml8=";
   };
 
   nativeBuildInputs = [ pkg-config ];
