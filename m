From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: test ign_sismologia component
Date: Wed, 23 Jun 2021 17:17:05 +0000
Message-ID: <127937.patch.3cac86ca3cc2@nixpkgs.nixlore.dev>
In-Reply-To: <127937@nixpkgs.nixlore.dev>
References: <127937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127937/commits/3cac86ca3cc28bafccd478fbadc7c75040066b12
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 3752e2c6d74c..de85e7435e5e 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -465,6 +465,7 @@ in with py.pkgs; buildPythonApplication rec {
     "iaqualink"
     "icloud"
     "ifttt"
+    "ign_sismologia"
     "image"
     "image_processing"
     "imap_email_content"
