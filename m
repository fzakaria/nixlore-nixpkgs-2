From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test upcloud component
Date: Sun, 27 Jun 2021 11:57:03 +0000
Message-ID: <128306.patch.59245deb1468@nixpkgs.nixlore.dev>
In-Reply-To: <128306@nixpkgs.nixlore.dev>
References: <128306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128306/commits/59245deb146837de15f9b1e71335973cbc8d5449
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index c31dde4fd3ed..2b483ece0089 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -717,6 +717,7 @@ in with py.pkgs; buildPythonApplication rec {
     "unifi_direct"
     "universal"
     "upb"
+    "upcloud"
     "updater"
     "upnp"
     "uptime"
