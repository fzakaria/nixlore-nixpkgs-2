From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component-packages
Date: Sat, 16 Apr 2022 20:23:41 +0000
Message-ID: <168963.patch.ed778189c96f@nixpkgs.nixlore.dev>
In-Reply-To: <168963@nixpkgs.nixlore.dev>
References: <168963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168963/commits/ed778189c96fa0a2b1057b1a24256992520f5171
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 7017331af86d..c542eeadb677 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2189,7 +2189,8 @@
       boto3
     ];
     "rova" = ps: with ps; [
-    ]; # missing inputs: rova
+      rova
+    ];
     "rpi_camera" = ps: with ps; [
     ];
     "rpi_gpio" = ps: with ps; [
