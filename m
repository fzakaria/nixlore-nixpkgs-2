From: "Ethin Probst" <harlydavidsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Alire: Add year of commit and remove package name and period from description . Signed-off-by: Ethin Probst <harlydavidsen@gmail.com>
Date: Fri, 22 Jul 2022 03:28:38 +0000
Message-ID: <182418.patch.93d11e5167a4@nixpkgs.nixlore.dev>
In-Reply-To: <182418@nixpkgs.nixlore.dev>
References: <182418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182418/commits/93d11e5167a42f2002653b52a22464ac36fd15c9
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/alire/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/alire/default.nix b/pkgs/development/tools/alire/default.nix
index cb7c4182c3e0..5a97b2a9a8f2 100644
--- a/pkgs/development/tools/alire/default.nix
+++ b/pkgs/development/tools/alire/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation {
   pname = "alire";
-  version = "1.3-dev";
+  version = "1.3-dev-2022-06-24";
   src = fetchFromGitHub {
     owner = "alire-project";
     repo = "alire";
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     homepage = "https://github.com/alire-project/alire";
-    description = "ALIRE: Ada LIbrary REpository.";
+    description = "Ada LIbrary REpository";
     license = licenses.gpl3;
     maintainers = with maintainers; [ ethindp ];
   };
