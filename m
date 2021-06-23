From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test hlk_sw16 component
Date: Wed, 23 Jun 2021 14:35:04 +0000
Message-ID: <127915.patch.18afd8c4c68b@nixpkgs.nixlore.dev>
In-Reply-To: <127915@nixpkgs.nixlore.dev>
References: <127915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127915/commits/18afd8c4c68b932233ab6a75ca996bd07910198d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 5bf5a5d9eb96..b10b16f06c63 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -445,6 +445,7 @@ in with py.pkgs; buildPythonApplication rec {
     "history"
     "history_stats"
     "hive"
+    "hlk_sw16"
     "home_connect"
     "home_plus_control"
     "homeassistant"
