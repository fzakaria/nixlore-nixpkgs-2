From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] fixup! nixos/modules: Add timetagger service
Date: Sun, 20 Aug 2023 13:39:20 +0000
Message-ID: <250356.patch.3469c2bb15ed@nixpkgs.nixlore.dev>
In-Reply-To: <250356@nixpkgs.nixlore.dev>
References: <250356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250356/commits/3469c2bb15ed152a390726b571330466f77b6361
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/timetagger.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/timetagger.nix b/nixos/modules/services/web-apps/timetagger.nix
index 03772b68de1c..1766c125ba4d 100644
--- a/nixos/modules/services/web-apps/timetagger.nix
+++ b/nixos/modules/services/web-apps/timetagger.nix
@@ -12,7 +12,7 @@ in {
       };
 
       address = mkOption {
-        type = ipAddress;
+        type = types.ipAddress;
         default = "127.0.0.1";
         description = mdDoc ''
           Address to run timetagger under
