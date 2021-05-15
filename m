From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: enable gios tests
Date: Sat, 15 May 2021 22:12:57 +0000
Message-ID: <123171.patch.070eec75bb28@nixpkgs.nixlore.dev>
In-Reply-To: <123171@nixpkgs.nixlore.dev>
References: <123171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123171/commits/070eec75bb285823038198d930a8ebffbfdc5cbf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 13413a840753..4037df887059 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -359,6 +359,7 @@ in with py.pkgs; buildPythonApplication rec {
     "geo_location"
     "geofency"
     "glances"
+    "gios"
     "google"
     "google_assistant"
     "google_domains"
