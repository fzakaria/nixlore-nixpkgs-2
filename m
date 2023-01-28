From: "Dor Zion" <DorZion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dbeaver: 22.2.2 -> 22.3.3
Date: Sat, 28 Jan 2023 18:32:09 +0000
Message-ID: <213199.patch.4674df15aeb3@nixpkgs.nixlore.dev>
In-Reply-To: <213199@nixpkgs.nixlore.dev>
References: <213199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213199/commits/4674df15aeb3c32b02d516f0c9678098eeadec71
X-GitHub-Login: DorZion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dbeaver/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
index 07d0534f0734..6db1ac0f0dc5 100644
--- a/pkgs/applications/misc/dbeaver/default.nix
+++ b/pkgs/applications/misc/dbeaver/default.nix
@@ -23,16 +23,16 @@
   inherit maven; # use overridden maven version (see dbeaver's entry in all-packages.nix)
 }) rec {
   pname = "dbeaver";
-  version = "22.2.2"; # When updating also update mvnSha256
+  version = "22.3.3"; # When updating also update mvnSha256
 
   src = fetchFromGitHub {
     owner = "dbeaver";
     repo = "dbeaver";
     rev = version;
-    sha256 = "sha256-TUdtrhQ1JzqZx+QNauNA1P/+WDSSeOGIgGX3SdS0JTI=";
+    sha256 = "sha256-9lGET8n6GVsYYoJ6dmLFi14smpSUWDDOWJK85F44yn8=";
   };
 
-  mvnSha256 = "uu7UNRIuAx2GOh4+YxxoGRcV5QO8C72q32e0ynJdgFo=";
+  mvnSha256 = "vS7lPTDfMiA0m0nR8B2x8t5Qag031jxxjfOeEXJ/SaE=";
   mvnParameters = "-P desktop,all-platforms";
 
   nativeBuildInputs = [
