From: "Michael Gregson" <mgregson@conduit.financial>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add myself to the maintainers list
Date: Wed, 10 May 2023 19:53:42 +0000
Message-ID: <231149.patch.886fa6e8af52@nixpkgs.nixlore.dev>
In-Reply-To: <231149@nixpkgs.nixlore.dev>
References: <231149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231149/commits/886fa6e8af52f8410590c2aef9d5bbf0a7b7361b
X-GitHub-Login: mgregson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my second patch to the tlaplus package and I agreed to add
myself as a maintainer on my next contribution.
---
 maintainers/maintainer-list.nix                     | 5 +++++
 pkgs/applications/science/logic/tlaplus/default.nix | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 75452d43570c..6b1c13a598ac 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10145,6 +10145,11 @@
     githubId = 9469313;
     name = "Gregoire Martinache";
   };
+  mgregson = {
+    github = "mgregson";
+    githubId = 333572;
+    name = "Michael Gregson";
+  };
   mgttlinger = {
     email = "megoettlinger@gmail.com";
     github = "mgttlinger";
diff --git a/pkgs/applications/science/logic/tlaplus/default.nix b/pkgs/applications/science/logic/tlaplus/default.nix
index 5004e42a43ff..2d2542a607a5 100644
--- a/pkgs/applications/science/logic/tlaplus/default.nix
+++ b/pkgs/applications/science/logic/tlaplus/default.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license     = lib.licenses.mit;
     platforms   = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ florentc thoughtpolice ];
+    maintainers = with lib.maintainers; [ florentc thoughtpolice mgregson ];
   };
 }
