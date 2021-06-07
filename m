From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: enable elgato tests
Date: Mon, 07 Jun 2021 07:39:00 +0000
Message-ID: <126047.patch.b8c049eee6d0@nixpkgs.nixlore.dev>
In-Reply-To: <126047@nixpkgs.nixlore.dev>
References: <126047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126047/commits/b8c049eee6d05ba8862fd1eac45b60f1fa220dd0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index d22b23c3b6e4..e2c8d574acef 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -351,6 +351,7 @@ in with py.pkgs; buildPythonApplication rec {
     "eafm"
     "econet"
     "efergy"
+    "elgato"
     "emonitor"
     "emulated_hue"
     "enphase_envoy"
