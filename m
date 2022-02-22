From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certipy: 2.0 -> 2.0.4
Date: Tue, 22 Feb 2022 02:52:02 +0000
Message-ID: <161310.patch.9589f8d615d8@nixpkgs.nixlore.dev>
In-Reply-To: <161310@nixpkgs.nixlore.dev>
References: <161310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161310/commits/9589f8d615d8c43110f89464dba178ffbd4fcc09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/certipy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/certipy/default.nix b/pkgs/tools/security/certipy/default.nix
index 536a1a502adb..26e415cb36a2 100644
--- a/pkgs/tools/security/certipy/default.nix
+++ b/pkgs/tools/security/certipy/default.nix
@@ -5,13 +5,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "certipy";
-  version = "2.0";
+  version = "2.0.4";
 
   src = fetchFromGitHub {
     owner = "ly4k";
     repo = "Certipy";
     rev = version;
-    hash = "sha256-xN0DrLrxWNCEy3HodA1pOJHYhDyA1sMRVIfefbXq45E=";
+    hash = "sha256-8p/RIFreZ2ClgSlTrZ3q6nqzFkgT2e0saGmnKZo4Iok=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
