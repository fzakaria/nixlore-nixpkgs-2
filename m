From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/home-assistant: take ultimate control!
Date: Sun, 27 Jun 2021 17:32:35 +0000
Message-ID: <128447.patch.28b7753922f0@nixpkgs.nixlore.dev>
In-Reply-To: <128447@nixpkgs.nixlore.dev>
References: <128447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128447/commits/28b7753922f0b878e6d284dd736d364628886e3d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/home-assistant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
index 4813fe863bfa..de7dc50a897d 100644
--- a/nixos/tests/home-assistant.nix
+++ b/nixos/tests/home-assistant.nix
@@ -6,7 +6,7 @@ let
   mqttPassword = "secret";
 in {
   name = "home-assistant";
-  meta.maintainers = lib.teams.home-assistant.members;
+  meta.maintainers = lib.maintainers.hexa;
 
   nodes.hass = { pkgs, ... }: {
     environment.systemPackages = with pkgs; [ mosquitto ];
