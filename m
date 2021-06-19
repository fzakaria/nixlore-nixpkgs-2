From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] home-assistant: test hangouts component
Date: Sat, 19 Jun 2021 11:39:34 +0000
Message-ID: <127460.patch.6db54500680f@nixpkgs.nixlore.dev>
In-Reply-To: <127460@nixpkgs.nixlore.dev>
References: <127460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127460/commits/6db54500680fd50421e8badbc58945074034f796
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index b0ba15e88203..3873692c3a1c 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -436,6 +436,7 @@ in with py.pkgs; buildPythonApplication rec {
     "growatt_server"
     "guardian"
     "habitica"
+    "hangouts"
     "harmony"
     "hassio"
     "hddtemp"
