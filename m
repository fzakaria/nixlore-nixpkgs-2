From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] home-assistant: test hive component
Date: Sat, 19 Jun 2021 16:20:03 +0000
Message-ID: <127474.patch.6498fb43a626@nixpkgs.nixlore.dev>
In-Reply-To: <127474@nixpkgs.nixlore.dev>
References: <127474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127474/commits/6498fb43a62654131a64cb9304d75183f8923ffd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index d812c1539c6c..53cb0cac8430 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -443,6 +443,7 @@ in with py.pkgs; buildPythonApplication rec {
     "heos"
     "history"
     "history_stats"
+    "hive"
     "home_connect"
     "home_plus_control"
     "homeassistant"
