From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] https://github.com/NixOS/nixpkgs/pull/208685#pullrequestreview-1245859421
Date: Thu, 12 Jan 2023 19:47:31 +0000
Message-ID: <210416.patch.4700b1d44a2a@nixpkgs.nixlore.dev>
In-Reply-To: <210416@nixpkgs.nixlore.dev>
References: <210416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210416/commits/4700b1d44a2a99bff13d247e12d9cea3c8c26104
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/ath9k/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
index 68ef5faf80d9..619b71671c06 100644
--- a/pkgs/os-specific/linux/firmware/ath9k/default.nix
+++ b/pkgs/os-specific/linux/firmware/ath9k/default.nix
@@ -118,6 +118,11 @@ stdenv.mkDerivation (finalAttrs: {
       is quite rare in the wifi world.  Wifi chips have their own
       dedicated general-purpose CPUs.  This source code allows you
       to see what those CPUs are doing and modify their behavior.
+
+      The mailing list archive contains a great deal of useful
+      information about the firmware:
+
+        http://lists.infradead.org/mailman/listinfo/ath9k_htc_fw
     '';
     license = with lib.licenses; [ # see NOTICE.txt for details
       bsd3                # almost everything; "the ClearBSD licence"
@@ -139,7 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
     */
 
     sourceProvenance = [ lib.sourceTypes.fromSource ];
-    homepage = "http://lists.infradead.org/mailman/listinfo/ath9k_htc_fw";
+    homepage = "https://wireless.wiki.kernel.org/en/developers/gsoc/2012/ath9k_htc_open_firmware";
     downloadPage = "https://github.com/qca/open-ath9k-htc-firmware";
     changelog = "https://github.com/qca/open-ath9k-htc-firmware/tags";
   };
