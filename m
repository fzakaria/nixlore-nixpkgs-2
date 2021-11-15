From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mongodb-tools: 4.2.0 -> 100.5.1
Date: Mon, 15 Nov 2021 22:01:38 +0000
Message-ID: <146187.patch.19badcf76fab@nixpkgs.nixlore.dev>
In-Reply-To: <146187@nixpkgs.nixlore.dev>
References: <146187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146187/commits/19badcf76fab26e58fcaf856a3e5b78516a309a6
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mongodb-tools/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/mongodb-tools/default.nix b/pkgs/tools/misc/mongodb-tools/default.nix
index 7949a82edc48..99809f779f25 100644
--- a/pkgs/tools/misc/mongodb-tools/default.nix
+++ b/pkgs/tools/misc/mongodb-tools/default.nix
@@ -16,9 +16,8 @@ let
     "mongostat"
     "mongofiles"
     "mongotop"
-    "mongoreplay"
   ];
-  version = "4.2.0";
+  version = "100.5.1";
 
 in buildGoPackage {
   pname = "mongo-tools";
@@ -28,10 +27,10 @@ in buildGoPackage {
   subPackages = tools;
 
   src = fetchFromGitHub {
-    rev = "r${version}";
+    rev = version;
     owner = "mongodb";
     repo = "mongo-tools";
-    sha256 = "0mjwvx0cxvb6zam6jyr3753xjnwcygxcjzqhhlsq0b3xnwws9yh7";
+    sha256 = "sha256-Qxtb7DJOgrCUvoGVgmKh4qKS4duvEWwW9BLkdt5M5ZY=";
   };
 
   nativeBuildInputs = [ pkg-config ];
