From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: test debugpy component
Date: Thu, 17 Jun 2021 10:25:39 +0000
Message-ID: <127199.patch.c22cb663dbea@nixpkgs.nixlore.dev>
In-Reply-To: <127199@nixpkgs.nixlore.dev>
References: <127199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127199/commits/c22cb663dbea62ce0a47b9cdce0ab855a1f85972
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 13daf4fb8211..4e4d10ab9387 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -343,6 +343,7 @@ in with py.pkgs; buildPythonApplication rec {
     "daikin"
     "darksky"
     "datadog"
+    "debugpy"
     "deconz"
     "default_config"
     "demo"
