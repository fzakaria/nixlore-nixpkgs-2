From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test heos component
Date: Sat, 19 Jun 2021 15:39:26 +0000
Message-ID: <127471.patch.71de28cfa822@nixpkgs.nixlore.dev>
In-Reply-To: <127471@nixpkgs.nixlore.dev>
References: <127471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127471/commits/71de28cfa822751122d6beebe2655197222e9f64
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 3873692c3a1c..d812c1539c6c 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -440,6 +440,7 @@ in with py.pkgs; buildPythonApplication rec {
     "harmony"
     "hassio"
     "hddtemp"
+    "heos"
     "history"
     "history_stats"
     "home_connect"
