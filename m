From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] fixup! nixos/modules: Add timetagger service
Date: Sun, 20 Aug 2023 13:39:13 +0000
Message-ID: <250356.patch.29c62361f420@nixpkgs.nixlore.dev>
In-Reply-To: <250356@nixpkgs.nixlore.dev>
References: <250356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250356/commits/29c62361f4203d8f118c436269512a14686aa8ee
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/timetagger.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/timetagger.nix b/nixos/modules/services/web-apps/timetagger.nix
index cc86e06ed761..dca681357794 100644
--- a/nixos/modules/services/web-apps/timetagger.nix
+++ b/nixos/modules/services/web-apps/timetagger.nix
@@ -55,7 +55,7 @@ in {
     };
 
     systemd.services.timetagger = {
-      description = "Timetagger configuration";
+      description = "Timetagger server";
       wants = [ "network-online.service" ];
       wantedBy = [ "multi-user.target" ];
       after = [
