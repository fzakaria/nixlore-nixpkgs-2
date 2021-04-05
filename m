From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] appdaemon: remove peterhoeg from maintainers
Date: Mon, 05 Apr 2021 23:22:20 +0000
Message-ID: <118633.patch.df34ff2a7b20@nixpkgs.nixlore.dev>
In-Reply-To: <118633@nixpkgs.nixlore.dev>
References: <118633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118633/commits/df34ff2a7b2041c00f6a1b70fcc262993c66f73b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/118633\#discussion_r607862567
---
 pkgs/servers/home-assistant/appdaemon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/appdaemon.nix b/pkgs/servers/home-assistant/appdaemon.nix
index 5500a891200a..f805d45b2124 100644
--- a/pkgs/servers/home-assistant/appdaemon.nix
+++ b/pkgs/servers/home-assistant/appdaemon.nix
@@ -82,6 +82,6 @@ in python.pkgs.buildPythonApplication rec {
     description = "Sandboxed Python execution environment for writing automation apps for Home Assistant";
     homepage = "https://github.com/AppDaemon/appdaemon";
     license = licenses.mit;
-    maintainers = with maintainers; [ peterhoeg ] ++ teams.home-assistant.members;
+    maintainers = teams.home-assistant.members;
   };
 }
