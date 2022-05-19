From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/profiles/minimal: disable udisks service
Date: Thu, 19 May 2022 18:29:27 +0000
Message-ID: <173661.patch.362d351845c7@nixpkgs.nixlore.dev>
In-Reply-To: <173661@nixpkgs.nixlore.dev>
References: <173661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173661/commits/362d351845c7522e880824ee12ade8b4f8956bc3
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/minimal.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
index 2bf630be3f71..bd1b2b452189 100644
--- a/nixos/modules/profiles/minimal.nix
+++ b/nixos/modules/profiles/minimal.nix
@@ -22,6 +22,8 @@ with lib;
 
   services.logrotate.enable = mkDefault false;
 
+  services.udisks2.enable = mkDefault false;
+
   xdg.autostart.enable = mkDefault false;
   xdg.icons.enable = mkDefault false;
   xdg.mime.enable = mkDefault false;
