From: "Andy Richardson" <andy.john.richardson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/applications/graphics/figma/default.nix
Date: Wed, 01 Sep 2021 14:01:48 +0000
Message-ID: <136387.patch.8d7c9ee314fe@nixpkgs.nixlore.dev>
In-Reply-To: <136387@nixpkgs.nixlore.dev>
References: <136387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136387/commits/8d7c9ee314fe63eeffda8cecb7c2e221fe4462f3
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/graphics/figma/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/figma/default.nix b/pkgs/applications/graphics/figma/default.nix
index 7222e8f08760..83e56c31df4c 100644
--- a/pkgs/applications/graphics/figma/default.nix
+++ b/pkgs/applications/graphics/figma/default.nix
@@ -11,9 +11,8 @@ let
   figma-exec = stdenv.mkDerivation rec {
     inherit version;
     pname = "figma-exec";
-    src = pkgs.fetchurl {
-      url =
-        "https://github.com/Figma-Linux/figma-linux/releases/download/v${version}/figma-linux_${version}_linux_amd64.zip";
+    src = fetchurl {
+      url = "https://github.com/Figma-Linux/figma-linux/releases/download/v${version}/figma-linux_${version}_linux_amd64.zip";
       sha256 = "sha256-LqcjFLQeEQx/3HFy0mPoIynFy704omYVxv42IsY7s8k=";
     };
     buildInputs = [ unzip ];
