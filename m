From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test doorbird component
Date: Thu, 17 Jun 2021 10:55:24 +0000
Message-ID: <127205.patch.77afaab4455b@nixpkgs.nixlore.dev>
In-Reply-To: <127205@nixpkgs.nixlore.dev>
References: <127205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127205/commits/77afaab4455b1b4258da9defb1c944c64a1bd78c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 13daf4fb8211..6889edf55d9a 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -356,6 +356,7 @@ in with py.pkgs; buildPythonApplication rec {
     "dhcp"
     "dialogflow"
     "discovery"
+    "doorbird"
     "dsmr"
     "dte_energy_bridge"
     "duckdns"
