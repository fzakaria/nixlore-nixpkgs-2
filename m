From: "Johannes Schleifenbaum" <johannes@js-webcoding.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dbeaver: 22.2.3 -> 22.2.4
Date: Fri, 28 Oct 2022 07:16:42 +0000
Message-ID: <198222.patch.bee3c803a52d@nixpkgs.nixlore.dev>
In-Reply-To: <198222@nixpkgs.nixlore.dev>
References: <198222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198222/commits/bee3c803a52d6e93af940e474099c7ef18beb4ca
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dbeaver/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
index e50d3e934d90..a7d593e97772 100644
--- a/pkgs/applications/misc/dbeaver/default.nix
+++ b/pkgs/applications/misc/dbeaver/default.nix
@@ -21,16 +21,16 @@
 
 javaPackages.mavenfod rec {
   pname = "dbeaver";
-  version = "22.2.3"; # When updating also update mvnSha256
+  version = "22.2.4"; # When updating also update mvnSha256
 
   src = fetchFromGitHub {
     owner = "dbeaver";
     repo = "dbeaver";
     rev = version;
-    sha256 = "sha256-CY3Er+EmHA7fpOzwbo9vbcqkGW2AwLSB31RiEpRciaw=";
+    sha256 = "sha256-ebEEz7KWKFOP377vOZJ8gopcjbipnDmOkjQ6l6jhMVw=";
   };
 
-  mvnSha256 = "4O8Tc3OhrHOtMpAOkvj75OwsVvw+OrOtnQOqks7nO3o=";
+  mvnSha256 = "iLNdHcXC1EqWtWd446F1nqfW1FfVpl8c81+fFj0RCgY=";
   mvnParameters = "-P desktop,all-platforms";
 
   nativeBuildInputs = [
