From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] home-assistant: test more components
Date: Tue, 15 Jun 2021 13:04:40 +0000
Message-ID: <126945.patch.15cdd5dd09ac@nixpkgs.nixlore.dev>
In-Reply-To: <126945@nixpkgs.nixlore.dev>
References: <126945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126945/commits/15cdd5dd09ac08755ce5b3c4d4c7f820e80db41c
X-GitHub-Login: kira64xyz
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
