From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test blink component
Date: Tue, 15 Jun 2021 18:07:29 +0000
Message-ID: <126977.patch.e49a3615a9d3@nixpkgs.nixlore.dev>
In-Reply-To: <126977@nixpkgs.nixlore.dev>
References: <126977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126977/commits/e49a3615a9d32d619b3ef1ddb851f7d30f63c12e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index eb2fa70bbb92..2f1c053ea26f 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -308,6 +308,7 @@ in with py.pkgs; buildPythonApplication rec {
     "binary_sensor"
     "blackbird"
     "blebox"
+    "blink"
     "blueprint"
     "bluetooth_le_tracker"
     "bond"
