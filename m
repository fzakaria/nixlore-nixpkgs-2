From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: enable enphase_envoy tests
Date: Wed, 19 May 2021 21:05:44 +0000
Message-ID: <123727.patch.a766776d63bd@nixpkgs.nixlore.dev>
In-Reply-To: <123727@nixpkgs.nixlore.dev>
References: <123727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123727/commits/a766776d63bdf80ed36ca37e5c359445cfa56d20
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 194569924c99..0da020cc0f77 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -325,6 +325,7 @@ in with py.pkgs; buildPythonApplication rec {
     "efergy"
     "emonitor"
     "emulated_hue"
+    "enphase_envoy"
     "esphome"
     "everlights"
     "ezviz"
