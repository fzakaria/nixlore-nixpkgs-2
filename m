From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test emulated_kasa and sense components
Date: Fri, 18 Jun 2021 13:45:44 +0000
Message-ID: <127351.patch.67ac6fd066ee@nixpkgs.nixlore.dev>
In-Reply-To: <127351@nixpkgs.nixlore.dev>
References: <127351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127351/commits/67ac6fd066eefbe299169eeae466c78dfaec4bbd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 04a2aed97de5..113a812f803c 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -371,6 +371,7 @@ in with py.pkgs; buildPythonApplication rec {
     "elgato"
     "emonitor"
     "emulated_hue"
+    "emulated_kasa"
     "enphase_envoy"
     "esphome"
     "everlights"
@@ -596,6 +597,7 @@ in with py.pkgs; buildPythonApplication rec {
     "script"
     "search"
     "season"
+    "sense"
     "sensor"
     "sentry"
     "sharkiq"
