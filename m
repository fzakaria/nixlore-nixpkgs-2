From: "Mike Purvis" <mpurvis@clearpathrobotics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maven: specify mainProgram
Date: Tue, 06 Jun 2023 18:08:17 +0000
Message-ID: <236320.patch.3e6aebfcd2b7@nixpkgs.nixlore.dev>
In-Reply-To: <236320@nixpkgs.nixlore.dev>
References: <236320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236320/commits/3e6aebfcd2b7e8de9052fb90c2cf0a02e47e1eff
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/apache-maven/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/build-managers/apache-maven/default.nix b/pkgs/development/tools/build-managers/apache-maven/default.nix
index 8e8df20795b3..cb09482146f1 100644
--- a/pkgs/development/tools/build-managers/apache-maven/default.nix
+++ b/pkgs/development/tools/build-managers/apache-maven/default.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
   inherit jdk;
 
   meta = with lib; {
+    mainProgram = "mvn";
     description = "Build automation tool (used primarily for Java projects)";
     homepage = "https://maven.apache.org/";
     license = licenses.asl20;
