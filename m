From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test enocean component
Date: Fri, 18 Jun 2021 16:04:53 +0000
Message-ID: <127374.patch.afbade0186ae@nixpkgs.nixlore.dev>
In-Reply-To: <127374@nixpkgs.nixlore.dev>
References: <127374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127374/commits/afbade0186aece50b961f41d41f026af0b6f4f49
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 113a812f803c..08a4f5a48965 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -372,6 +372,7 @@ in with py.pkgs; buildPythonApplication rec {
     "emonitor"
     "emulated_hue"
     "emulated_kasa"
+    "enocean"
     "enphase_envoy"
     "esphome"
     "everlights"
