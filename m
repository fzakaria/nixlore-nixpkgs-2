From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: enable ovo_energy tests
Date: Sat, 15 May 2021 23:10:15 +0000
Message-ID: <123176.patch.9b6fa6513432@nixpkgs.nixlore.dev>
In-Reply-To: <123176@nixpkgs.nixlore.dev>
References: <123176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123176/commits/9b6fa65134326d542d0b41e8e00cc8294bd21a04
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 7616dc0ee879..97f625c69680 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -328,6 +328,7 @@ in with py.pkgs; buildPythonApplication rec {
     "ondilo_ico"
     "openerz"
     "opentherm_gw"
+    "ovo_energy"
     "ozw"
     "panel_custom"
     "panel_iframe"
