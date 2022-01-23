From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.stups-pierone: 1.1.45 -> 1.1.49
Date: Sun, 23 Jan 2022 03:15:13 +0000
Message-ID: <156254.patch.99f362f0474c@nixpkgs.nixlore.dev>
In-Reply-To: <156254@nixpkgs.nixlore.dev>
References: <156254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156254/commits/99f362f0474cc33d7ac78a90c7d8fbccb6ca9d36
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stups-pierone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stups-pierone/default.nix b/pkgs/development/python-modules/stups-pierone/default.nix
index 92cd344edb6d..4757cd323186 100644
--- a/pkgs/development/python-modules/stups-pierone/default.nix
+++ b/pkgs/development/python-modules/stups-pierone/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "stups-pierone";
-  version = "1.1.45";
+  version = "1.1.49";
   disabled = !isPy3k;
 
   src = fetchFromGitHub {
     owner = "zalando-stups";
     repo = "pierone-cli";
     rev = version;
-    sha256 = "1ggfizw27wpcagbbk15xpfrhq6b250cx4278b5d7y8s438g128cs";
+    sha256 = "1kb1lpnxbcq821mx75vzapndvxfvsdrplyhsqjq4vdhyqrx2dn3q";
   };
 
   propagatedBuildInputs = [
