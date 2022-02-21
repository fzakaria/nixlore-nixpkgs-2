From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] datreee: 0.15.19 -> 0.15.22
Date: Mon, 21 Feb 2022 06:54:14 +0000
Message-ID: <161175.patch.9d1fd9e84b66@nixpkgs.nixlore.dev>
In-Reply-To: <161175@nixpkgs.nixlore.dev>
References: <161175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161175/commits/9d1fd9e84b6674df96ee48668510737215150816
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/datree/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/datree/default.nix b/pkgs/development/tools/datree/default.nix
index 04eb5c991836..b7cde5f80a97 100644
--- a/pkgs/development/tools/datree/default.nix
+++ b/pkgs/development/tools/datree/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "datree";
-  version = "0.15.19";
+  version = "0.15.22";
 
   src = fetchFromGitHub {
     owner = "datreeio";
     repo = "datree";
     rev = version;
-    sha256 = "sha256-qanDrPtgbLF0ObWGVtfYxANMspuJqcfQj2aMnHpwG80=";
+    hash = "sha256-g5u2QQtVmNp01KtUKwC8uoEIuoBDLHsOlRz1Mv0n/y8=";
   };
 
-  vendorSha256 = "sha256-NUzmMEk6Pt1W0FFeJqVG7N6RrltZh35y+ySTbFIU4sY=";
+  vendorSha256 = "sha256-O1ENQCCc0iSAMfZWczoiGMCSx4tu/R/CPsztPx7APuA=";
 
   ldflags = [
     "-s"
