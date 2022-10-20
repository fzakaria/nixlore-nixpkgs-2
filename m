From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shot-scraper: add changelog to meta
Date: Thu, 20 Oct 2022 20:43:01 +0000
Message-ID: <196974.patch.910b639bff3d@nixpkgs.nixlore.dev>
In-Reply-To: <196974@nixpkgs.nixlore.dev>
References: <196974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196974/commits/910b639bff3d2d7cac4e7095ef545bb41a3a8dec
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/shot-scraper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/graphics/shot-scraper/default.nix b/pkgs/tools/graphics/shot-scraper/default.nix
index 4555f6548068..ff10e8f3b7cd 100644
--- a/pkgs/tools/graphics/shot-scraper/default.nix
+++ b/pkgs/tools/graphics/shot-scraper/default.nix
@@ -31,6 +31,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     description = "A command-line utility for taking automated screenshots of websites";
     homepage = "https://github.com/simonw/shot-scraper";
+    changelog = "https://github.com/simonw/shot-scraper/releases/tag/${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ techknowlogick ];
   };
