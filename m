From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test control4 component
Date: Wed, 16 Jun 2021 13:06:54 +0000
Message-ID: <127088.patch.5f3f57281c20@nixpkgs.nixlore.dev>
In-Reply-To: <127088@nixpkgs.nixlore.dev>
References: <127088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127088/commits/5f3f57281c208ab8db8f048232ac31ae701fe572
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index ac84462d9f39..6ca15a8a4e59 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -332,6 +332,7 @@ in with py.pkgs; buildPythonApplication rec {
     "compensation"
     "config"
     "configurator"
+    "control4"
     "conversation"
     "coronavirus"
     "counter"
