From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/24] mozc: add missing license details
Date: Sun, 27 Aug 2023 03:32:35 +0000
Message-ID: <251706.patch.5f37a6791616@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706/commits/5f37a6791616283b434fcc6b51ced2ee9a584bbd
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mozc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mozc/default.nix b/pkgs/development/libraries/mozc/default.nix
index b0d41385e7dc9..c93f726cc1fac 100644
--- a/pkgs/development/libraries/mozc/default.nix
+++ b/pkgs/development/libraries/mozc/default.nix
@@ -231,7 +231,7 @@ buildBazelPackage {
       gpl2Only # mozcdic-ut-alt-cannadic.txt
       gpl2Plus # mozcdic-ut-skk-jisyo.txt
       mit # wil
-      publicDomain # src/data/test/stress_test, mozcdic-ut-place-names.txt, jp-zip-codes
+      publicDomain # src/data/test/stress_test, mozcdic-ut-place-names.txt, jp-zip-codes, Okinawa dictionary
     ];
     maintainers = with maintainers; [ musjj ];
     platforms = platforms.linux;
