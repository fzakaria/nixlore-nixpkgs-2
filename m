From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: enable pyvesync tests
Date: Thu, 13 May 2021 22:09:41 +0000
Message-ID: <122906.patch.156d2667b54d@nixpkgs.nixlore.dev>
In-Reply-To: <122906@nixpkgs.nixlore.dev>
References: <122906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122906/commits/156d2667b54d87e282e6ba1fdd6117ad89a2cad8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index a9d3ae02ea1f..5cac367cb901 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -397,6 +397,7 @@ in with py.pkgs; buildPythonApplication rec {
     "uptime"
     "vacuum"
     "verisure"
+    "vesync"
     "weather"
     "webhook"
     "websocket_api"
