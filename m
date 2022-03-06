From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/installer: let people know that generate-config pulseaudio lines don't necessarily need to be enabled
Date: Sun, 06 Mar 2022 22:54:14 +0000
Message-ID: <163075.patch.11dbc23d4985@nixpkgs.nixlore.dev>
In-Reply-To: <163075@nixpkgs.nixlore.dev>
References: <163075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163075/commits/11dbc23d4985fd80c36f80bf314bafa55c646296
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 71aaf7f253d9..ddce488898e7 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -166,7 +166,7 @@ in
         # Enable CUPS to print documents.
         # services.printing.enable = true;
 
-        # Enable sound.
+        # Enable sound (may be already enabled by a desktop manager like gnome).
         # sound.enable = true;
         # hardware.pulseaudio.enable = true;
 
