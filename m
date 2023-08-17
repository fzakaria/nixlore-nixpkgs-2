From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nvd: add `meta.mainProgram`
Date: Thu, 17 Aug 2023 11:04:53 +0000
Message-ID: <249725.patch.5da7c5adee78@nixpkgs.nixlore.dev>
In-Reply-To: <249725@nixpkgs.nixlore.dev>
References: <249725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249725/commits/5da7c5adee784ed040861f740546f715121d3060
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nvd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/nvd/default.nix b/pkgs/tools/package-management/nvd/default.nix
index cd2f10dd98c8..0fcd5e9afbbb 100644
--- a/pkgs/tools/package-management/nvd/default.nix
+++ b/pkgs/tools/package-management/nvd/default.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Nix/NixOS package version diff tool";
     homepage = "https://gitlab.com/khumba/nvd";
     license = licenses.asl20;
+    mainProgram = "nvd";
     maintainers = with maintainers; [ khumba ];
     platforms = platforms.all;
   };
