From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] home-assistant: test spc component
Date: Mon, 28 Jun 2021 15:07:00 +0000
Message-ID: <128515.patch.ae9ee37cc846@nixpkgs.nixlore.dev>
In-Reply-To: <128515@nixpkgs.nixlore.dev>
References: <128515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128515/commits/ae9ee37cc846de04128d19be81b19dda78fc6ad8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 3de4b2d22b0b..198def0a84f8 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -668,6 +668,7 @@ in with py.pkgs; buildPythonApplication rec {
     "sonos"
     "soundtouch"
     "spaceapi"
+    "spc"
     "speedtestdotnet"
     "spider"
     "spotify"
