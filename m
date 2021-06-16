From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant: update component-packages.nix
Date: Wed, 16 Jun 2021 14:24:33 +0000
Message-ID: <127096.patch.ae5c462f8d89@nixpkgs.nixlore.dev>
In-Reply-To: <127096@nixpkgs.nixlore.dev>
References: <127096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127096/commits/ae5c462f8d89ba62142bd8aba3de5deef2e0d7d5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 81374be42a81..0672c2904cc7 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -140,7 +140,7 @@
     "configurator" = ps: with ps; [ ];
     "control4" = ps: with ps; [ pycontrol4 ];
     "conversation" = ps: with ps; [ aiohttp-cors ];
-    "coolmaster" = ps: with ps; [ ]; # missing inputs: pycoolmasternet-async
+    "coolmaster" = ps: with ps; [ pycoolmasternet-async ];
     "coronavirus" = ps: with ps; [ coronavirus ];
     "counter" = ps: with ps; [ ];
     "cover" = ps: with ps; [ ];
