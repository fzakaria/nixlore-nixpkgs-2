From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: enable openerz tests
Date: Thu, 22 Apr 2021 20:17:13 +0000
Message-ID: <120262.patch.40d82c7abc00@nixpkgs.nixlore.dev>
In-Reply-To: <120262@nixpkgs.nixlore.dev>
References: <120262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120262/commits/40d82c7abc00bce5fde9aba3a5c8d45461da8d76
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 1ebc381c6cc2..d4516167fddd 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -324,6 +324,7 @@ in with py.pkgs; buildPythonApplication rec {
     "number"
     "omnilogic"
     "ondilo_ico"
+    "openerz"
     "ozw"
     "panel_custom"
     "panel_iframe"
