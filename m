From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test synology_dsm component
Date: Sun, 27 Jun 2021 10:47:29 +0000
Message-ID: <128296.patch.654ca5242128@nixpkgs.nixlore.dev>
In-Reply-To: <128296@nixpkgs.nixlore.dev>
References: <128296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128296/commits/654ca524212865bc7f68a3c769b1857d86bb85d7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index b6d4229b0189..d1f5a1ea1c8c 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -682,6 +682,7 @@ in with py.pkgs; buildPythonApplication rec {
     "switch"
     "switcher_kis"
     "syncthing"
+    "synology_dsm"
     "system_health"
     "system_log"
     "tado"
