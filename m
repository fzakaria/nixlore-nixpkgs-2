From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/team-list: sort llvm members
Date: Wed, 22 Mar 2023 21:19:17 +0000
Message-ID: <222609.patch.14d9206fae6b@nixpkgs.nixlore.dev>
In-Reply-To: <222609@nixpkgs.nixlore.dev>
References: <222609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222609/commits/14d9206fae6bbc2607ca28089b3ebb22b6b28507
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 2201fc7f76bc..ae14865d484c 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -424,11 +424,11 @@ with lib.maintainers; {
 
   llvm = {
     members = [
+      dtzWill
       ericson2314
-      sternenseemann
       lovek323
-      dtzWill
       primeos
+      sternenseemann
     ];
     scope = "Maintain LLVM package sets and related packages";
     shortName = "LLVM";
