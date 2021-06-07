From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: enable garmin_connect tests
Date: Mon, 07 Jun 2021 13:20:58 +0000
Message-ID: <126067.patch.b74d567ff38d@nixpkgs.nixlore.dev>
In-Reply-To: <126067@nixpkgs.nixlore.dev>
References: <126067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126067/commits/b74d567ff38dc93736133e1476597653eb89d753
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 6f06ec0a823c..d184953bf8e5 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -383,6 +383,7 @@ in with py.pkgs; buildPythonApplication rec {
     "fritzbox"
     "fritzbox_callmonitor"
     "frontend"
+    "garmin_connect"
     "generic"
     "generic_thermostat"
     "geo_json_events"
