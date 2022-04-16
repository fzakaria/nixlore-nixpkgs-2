From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component-packages
Date: Sat, 16 Apr 2022 20:09:58 +0000
Message-ID: <168961.patch.acac82f1caad@nixpkgs.nixlore.dev>
In-Reply-To: <168961@nixpkgs.nixlore.dev>
References: <168961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168961/commits/acac82f1caad842b5089353fb03864b7dd7dc964
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 7017331af86d..4d0aa7037bdb 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1534,7 +1534,8 @@
       pymeteireann
     ];
     "meteo_france" = ps: with ps; [
-    ]; # missing inputs: meteofrance-api
+      meteofrance-api
+    ];
     "meteoalarm" = ps: with ps; [
       meteoalertapi
     ];
@@ -3416,6 +3417,7 @@
     "meraki"
     "met"
     "met_eireann"
+    "meteo_france"
     "meteoclimatic"
     "microsoft_face"
     "microsoft_face_detect"
