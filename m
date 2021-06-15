From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: test more components
Date: Tue, 15 Jun 2021 11:39:12 +0000
Message-ID: <126938.patch.b9ff2b61c161@nixpkgs.nixlore.dev>
In-Reply-To: <126938@nixpkgs.nixlore.dev>
References: <126938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126938/commits/b9ff2b61c161b6d3f1b9c24ba61a9fd414216410
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index dcb426f0359e..819b1cf808fa 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -388,7 +388,9 @@ in with py.pkgs; buildPythonApplication rec {
     "fritzbox"
     "fritzbox_callmonitor"
     "frontend"
+    "garages_amsterdam"
     "garmin_connect"
+    "gdacs"
     "generic"
     "generic_thermostat"
     "geo_json_events"
@@ -397,8 +399,8 @@ in with py.pkgs; buildPythonApplication rec {
     "geofency"
     "geonetnz_quakes"
     "geonetnz_volcano"
-    "glances"
     "gios"
+    "glances"
     "gogogate2"
     "google"
     "google_assistant"
