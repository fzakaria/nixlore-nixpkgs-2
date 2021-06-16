From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test coolmaster component
Date: Wed, 16 Jun 2021 14:24:34 +0000
Message-ID: <127096.patch.fd51d5a8abb2@nixpkgs.nixlore.dev>
In-Reply-To: <127096@nixpkgs.nixlore.dev>
References: <127096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127096/commits/fd51d5a8abb2a2767a1099e5ed8bd186e8bf098f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index c5550861b29a..5ef4e59a35fe 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -337,6 +337,7 @@ in with py.pkgs; buildPythonApplication rec {
     "configurator"
     "control4"
     "conversation"
+    "coolmaster"
     "coronavirus"
     "counter"
     "cover"
