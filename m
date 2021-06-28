From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test starline component
Date: Mon, 28 Jun 2021 14:24:05 +0000
Message-ID: <128508.patch.0e6f2e2201a7@nixpkgs.nixlore.dev>
In-Reply-To: <128508@nixpkgs.nixlore.dev>
References: <128508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128508/commits/0e6f2e2201a78f663f4cb159ebf79f03c61c778b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 3de4b2d22b0b..e3f799cc0848 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -674,6 +674,7 @@ in with py.pkgs; buildPythonApplication rec {
     "sql"
     "squeezebox"
     "ssdp"
+    "starline"
     "startca"
     "statistics"
     "statsd"
