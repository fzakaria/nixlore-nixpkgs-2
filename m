From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test emulated_roku component
Date: Fri, 18 Jun 2021 21:49:03 +0000
Message-ID: <127418.patch.3b35637fdc6a@nixpkgs.nixlore.dev>
In-Reply-To: <127418@nixpkgs.nixlore.dev>
References: <127418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127418/commits/3b35637fdc6a34bc3e1017662424b81054c6a12a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 1f52ca95d732..87fdb9f42316 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -372,6 +372,7 @@ in with py.pkgs; buildPythonApplication rec {
     "emonitor"
     "emulated_hue"
     "emulated_kasa"
+    "emulated_roku"
     "enocean"
     "enphase_envoy"
     "epson"
