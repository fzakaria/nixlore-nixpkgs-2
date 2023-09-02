From: "Icy-Thought" <icy-thought@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upscayl: 2.5.5 -> 2.7.5
Date: Sat, 02 Sep 2023 14:05:49 +0000
Message-ID: <252943.patch.6486bfb81e50@nixpkgs.nixlore.dev>
In-Reply-To: <252943@nixpkgs.nixlore.dev>
References: <252943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252943/commits/6486bfb81e50c72fa090a7409560942de84c6afa
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/upscayl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/upscayl/default.nix b/pkgs/applications/graphics/upscayl/default.nix
index 84d33fa741ae4..87315bae2cacc 100644
--- a/pkgs/applications/graphics/upscayl/default.nix
+++ b/pkgs/applications/graphics/upscayl/default.nix
@@ -4,11 +4,11 @@
   lib,
 }: let
   pname = "upscayl";
-  version = "2.5.5";
+  version = "2.7.5";
 
   src = fetchurl {
     url = "https://github.com/upscayl/upscayl/releases/download/v${version}/upscayl-${version}-linux.AppImage";
-    hash = "sha256-qpLxOGphR9iHvtb8AZZaMict/g8wLkL7Dhr4mt3LZdk=";
+    hash = "sha256-vJDpwf/N3rk5Bd9hBNpoNtlIAgn+Y77MF231ZOhLNeI=";
   };
 
   appimageContents = appimageTools.extractType2 {
