From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test ecobee component
Date: Thu, 17 Jun 2021 22:39:18 +0000
Message-ID: <127271.patch.7865fdd5d11a@nixpkgs.nixlore.dev>
In-Reply-To: <127271@nixpkgs.nixlore.dev>
References: <127271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127271/commits/7865fdd5d11af720d4a5da2e3a48e36d3f1f2996
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index d22b23c3b6e4..bce1ad21e711 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -349,6 +349,7 @@ in with py.pkgs; buildPythonApplication rec {
     "duckdns"
     "dyson"
     "eafm"
+    "ecobee"
     "econet"
     "efergy"
     "emonitor"
