From: "Ludovico Piero" <ludovicopiero@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] webcord: add meta.mainProgram
Date: Fri, 25 Aug 2023 10:08:40 +0000
Message-ID: <251340.patch.10473353c2d2@nixpkgs.nixlore.dev>
In-Reply-To: <251340@nixpkgs.nixlore.dev>
References: <251340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251340/commits/10473353c2d27ec1a4c6b2b0669abc8b40e4b396
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/webcord/default.nix            | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/webcord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/default.nix
index 00361a7e368a4..6a52d71073399 100644
--- a/pkgs/applications/networking/instant-messengers/webcord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/webcord/default.nix
@@ -84,6 +84,7 @@ buildNpmPackage rec {
     downloadPage = "https://github.com/SpacingBat3/WebCord/releases";
     changelog = "https://github.com/SpacingBat3/WebCord/releases/tag/v${version}";
     license = licenses.mit;
+    mainProgram = "webcord";
     maintainers = with maintainers; [ huantian ];
     platforms = electron_25.meta.platforms;
   };
