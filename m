From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archivy: 1.1.1 -> 1.1.2
Date: Fri, 26 Mar 2021 21:11:33 +0000
Message-ID: <117728.patch.92b7f2e2c80e@nixpkgs.nixlore.dev>
In-Reply-To: <117728@nixpkgs.nixlore.dev>
References: <117728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117728/commits/92b7f2e2c80e11a54e308b52ee554ee5e7968e91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/archivy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/archivy/default.nix b/pkgs/applications/misc/archivy/default.nix
index 70b3c71c0b39..4cfc85075df8 100644
--- a/pkgs/applications/misc/archivy/default.nix
+++ b/pkgs/applications/misc/archivy/default.nix
@@ -5,11 +5,11 @@
 
 buildPythonApplication rec {
   pname = "archivy";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-yUXsTPb5oJYZA9MlHz7eLowRjD/ltq5VLTHeOMqcL/M=";
+    sha256 = "3b92ad441d703a0e620bb04e2393e970598a8cf68d864d89c8097348bbec58ab";
   };
 
   # Relax some dependencies
