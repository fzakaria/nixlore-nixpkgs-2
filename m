From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: enable nightscout tests
Date: Wed, 17 Nov 2021 09:16:25 +0000
Message-ID: <146362.patch.72da520e40dd@nixpkgs.nixlore.dev>
In-Reply-To: <146362@nixpkgs.nixlore.dev>
References: <146362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146362/commits/72da520e40dd0c767ebe0e689f396191de25effe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 7f4c7d65a445..8fc7acc9972e 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -538,6 +538,7 @@ in with py.pkgs; buildPythonApplication rec {
     "neato"
     "netatmo"
     "nexia"
+    "nightscout"
     "no_ip"
     "notify"
     "notion"
