From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] datree: 0.15.16 -> 0.15.19
Date: Mon, 21 Feb 2022 06:54:13 +0000
Message-ID: <161175.patch.cda2ab7a91f3@nixpkgs.nixlore.dev>
In-Reply-To: <161175@nixpkgs.nixlore.dev>
References: <161175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161175/commits/cda2ab7a91f3b57b55536d41de6ba9e57637cec5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/datree/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/datree/default.nix b/pkgs/development/tools/datree/default.nix
index b50d348d7dbb..04eb5c991836 100644
--- a/pkgs/development/tools/datree/default.nix
+++ b/pkgs/development/tools/datree/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "datree";
-  version = "0.15.16";
+  version = "0.15.19";
 
   src = fetchFromGitHub {
     owner = "datreeio";
     repo = "datree";
     rev = version;
-    sha256 = "sha256-FIFsx6iSirUY14cn6E7CPhZQKtcgnyZ2fYghrMUx3Lw=";
+    sha256 = "sha256-qanDrPtgbLF0ObWGVtfYxANMspuJqcfQj2aMnHpwG80=";
   };
 
-  vendorSha256 = "sha256-HaOgRbF3gMsl6PufdB5IZ2sLunvPo4GeObLb7DRSD0o=";
+  vendorSha256 = "sha256-NUzmMEk6Pt1W0FFeJqVG7N6RrltZh35y+ySTbFIU4sY=";
 
   ldflags = [
     "-s"
