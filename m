From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test foobot component
Date: Tue, 15 Jun 2021 11:14:36 +0000
Message-ID: <126931.patch.90e0a7b04efa@nixpkgs.nixlore.dev>
In-Reply-To: <126931@nixpkgs.nixlore.dev>
References: <126931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126931/commits/90e0a7b04efacc3c7465c3bcaf360b2150ee03f4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 551ab4dedf64..d7f967c41da1 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -381,6 +381,7 @@ in with py.pkgs; buildPythonApplication rec {
     "flux"
     "folder"
     "folder_watcher"
+    "foobot"
     "freebox"
     "freedns"
     "fritz"
