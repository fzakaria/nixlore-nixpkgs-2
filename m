From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s-tui: 1.1.3 -> 1.1.4
Date: Sat, 30 Jul 2022 17:12:26 +0000
Message-ID: <184014.patch.44387033837b@nixpkgs.nixlore.dev>
In-Reply-To: <184014@nixpkgs.nixlore.dev>
References: <184014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184014/commits/44387033837bd7b4503c89616e6375eba633324d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/s-tui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/s-tui/default.nix b/pkgs/tools/system/s-tui/default.nix
index 5c759eea8a12..8c7397bbdf9f 100644
--- a/pkgs/tools/system/s-tui/default.nix
+++ b/pkgs/tools/system/s-tui/default.nix
@@ -8,11 +8,11 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "s-tui";
-  version = "1.1.3";
+  version = "1.1.4";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "sha256-t3h8d0yc7i3UvO8CVfBd3/3h3RfGN6yE6hutymOZUdA=";
+    sha256 = "sha256-soVrmzlVy0zrqvOclR7SfPphp4xAEHv+xdr0NN19ye0=";
   };
 
   propagatedBuildInputs = with python3Packages; [
