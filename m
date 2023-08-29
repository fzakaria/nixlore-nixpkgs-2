From: "shadeyg56" <shadeyg56@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grapejuice: add build dependency
Date: Tue, 29 Aug 2023 05:25:51 +0000
Message-ID: <252082.patch.63d34434f111@nixpkgs.nixlore.dev>
In-Reply-To: <252082@nixpkgs.nixlore.dev>
References: <252082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252082/commits/63d34434f111d9800ceb152fd30097c0456aa1ca
X-GitHub-Login: shadeyg56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/grapejuice/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/grapejuice/default.nix b/pkgs/games/grapejuice/default.nix
index abc882b300b8f..37d67c0ef0ae4 100644
--- a/pkgs/games/grapejuice/default.nix
+++ b/pkgs/games/grapejuice/default.nix
@@ -55,6 +55,7 @@ python3Packages.buildPythonApplication rec  {
     unidecode
     click
     pydantic
+    pip
   ];
 
   dontWrapGApps = true;
