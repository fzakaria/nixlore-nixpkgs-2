From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] asterisk: fix comment about version
Date: Tue, 15 Nov 2022 13:56:37 +0000
Message-ID: <201323.patch.94b4a737bfeb@nixpkgs.nixlore.dev>
In-Reply-To: <201323@nixpkgs.nixlore.dev>
References: <201323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201323/commits/94b4a737bfebd2b2c1159ebaa2ce88bb55586007
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/asterisk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/asterisk/default.nix b/pkgs/servers/asterisk/default.nix
index 447c391f43bb..36927f4f6d3a 100644
--- a/pkgs/servers/asterisk/default.nix
+++ b/pkgs/servers/asterisk/default.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  # remove when upgrading to pjsip >1.12.1
+  # remove when upgrading to pjsip >2.12.1
   pjsip_patches = [
     (fetchpatch {
       name = "0150-CVE-2022-31031.patch";
