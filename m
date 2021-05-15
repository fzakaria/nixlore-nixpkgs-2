From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: enable growatt_server tests
Date: Sat, 15 May 2021 23:49:30 +0000
Message-ID: <123179.patch.9ca996cfa1d1@nixpkgs.nixlore.dev>
In-Reply-To: <123179@nixpkgs.nixlore.dev>
References: <123179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123179/commits/9ca996cfa1d1deaa6ed1ed75182787f6803f9b37
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 7616dc0ee879..9045264b4533 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -259,6 +259,7 @@ in with py.pkgs; buildPythonApplication rec {
     "geo_json_events"
     "geo_location"
     "group"
+    "growatt_server"
     "hddtemp"
     "history"
     "history_stats"
