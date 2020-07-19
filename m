From: "Sebastien Bariteau" <numkem@numkem.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix stdenv usage
Date: Sun, 19 Jul 2020 19:50:47 +0000
Message-ID: <93483.patch.fa56fcb69d41@nixpkgs.nixlore.dev>
In-Reply-To: <93483@nixpkgs.nixlore.dev>
References: <93483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93483/commits/fa56fcb69d41dcda9d3102d02647efa9d75454ba
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/espanso.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
index a070fc061312..cd2eadf88168 100644
--- a/nixos/modules/services/desktops/espanso.nix
+++ b/nixos/modules/services/desktops/espanso.nix
@@ -3,7 +3,7 @@
 with lib;
 let cfg = config.services.espanso;
 in {
-  meta = { maintainers = with stdenv.lib.maintainers; [ numkem ]; };
+  meta = { maintainers = with lib.maintainers; [ numkem ]; };
 
   options = {
     services.espanso = { enable = options.mkEnableOption "Espanso"; };
