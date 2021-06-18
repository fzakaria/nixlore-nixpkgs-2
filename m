From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test epson component
Date: Fri, 18 Jun 2021 14:06:07 +0000
Message-ID: <127358.patch.e60c5875ed72@nixpkgs.nixlore.dev>
In-Reply-To: <127358@nixpkgs.nixlore.dev>
References: <127358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127358/commits/e60c5875ed721324e63f812029baaaa507d3a0e7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 04a2aed97de5..9ca3919fb3b9 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -372,6 +372,7 @@ in with py.pkgs; buildPythonApplication rec {
     "emonitor"
     "emulated_hue"
     "enphase_envoy"
+    "epson"
     "esphome"
     "everlights"
     "ezviz"
