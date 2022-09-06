From: "CompEng001" <sb1501@canterbury.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add CompEng0001
Date: Tue, 06 Sep 2022 10:20:12 +0000
Message-ID: <189990.patch.62a6b988982d@nixpkgs.nixlore.dev>
In-Reply-To: <189990@nixpkgs.nixlore.dev>
References: <189990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189990/commits/62a6b988982d6e5f241249fc9e56e5f067776d28
X-GitHub-Login: CompEng0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                         | 6 ++++++
 pkgs/applications/editors/vscode/extensions/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e80001cd8436..0cc85116168f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2622,6 +2622,12 @@
     github = "uninsane";
     githubId = 106709944;
   };
+  CompEng0001 = {
+    email = "sb1501@canterbury.ac.uk";
+    github = "CompEng0001";
+    githubId = 40290417;
+    name = "Seb Blair";
+  };
   collares = {
     email = "mauricio@collares.org";
     github = "collares";
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c2b1688f1dfe..d2c3816916be 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -63,7 +63,7 @@ let
           maintainers = with maintainers; [ CompEng0001 ];
         };
       };
-      
+ 
       _4ops.terraform = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "4ops";
