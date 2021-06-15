From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test blebox component
Date: Tue, 15 Jun 2021 17:46:28 +0000
Message-ID: <126975.patch.78a62d3e93c6@nixpkgs.nixlore.dev>
In-Reply-To: <126975@nixpkgs.nixlore.dev>
References: <126975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126975/commits/78a62d3e93c62ff3f34655c899144f2becbd13f3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index bf1798a905f5..8fba5108a760 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -306,6 +306,7 @@ in with py.pkgs; buildPythonApplication rec {
     "bayesian"
     "binary_sensor"
     "blackbird"
+    "blebox"
     "blueprint"
     "bluetooth_le_tracker"
     "bosch_shc"
