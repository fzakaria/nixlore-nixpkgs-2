From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] antlr4_10: add missing entry in all-packages.nix
Date: Thu, 27 Oct 2022 03:01:07 +0000
Message-ID: <198002.patch.04b196b496ba@nixpkgs.nixlore.dev>
In-Reply-To: <198002@nixpkgs.nixlore.dev>
References: <198002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198002/commits/04b196b496ba0d2272f6130e8f74c518f744fdbd
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd2d5ab061be..4f3c0f9a1396 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16095,6 +16095,7 @@ with pkgs;
 
   inherit (callPackages ../development/tools/parsing/antlr/4.nix { })
     antlr4_9
+    antlr4_10
     antlr4_11;
 
   antlr4 = antlr4_8;
