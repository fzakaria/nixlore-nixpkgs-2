From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test atag component
Date: Sun, 13 Jun 2021 22:10:00 +0000
Message-ID: <126793.patch.6e63407d4205@nixpkgs.nixlore.dev>
In-Reply-To: <126793@nixpkgs.nixlore.dev>
References: <126793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126793/commits/6e63407d4205b09f376b9aa728f259d83dd7e509
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index a6deea717568..ab2d28fa7789 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -294,6 +294,7 @@ in with py.pkgs; buildPythonApplication rec {
     "apprise"
     "arlo"
     "asuswrt"
+    "atag"
     "august"
     "aurora"
     "auth"
