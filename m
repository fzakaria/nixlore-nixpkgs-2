From: "panda2134" <ljypanda@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] esbuild_netlify: fix trailing space in esbuild_netlify
Date: Thu, 24 Nov 2022 13:58:46 +0000
Message-ID: <202678.patch.63b9a1a94248@nixpkgs.nixlore.dev>
In-Reply-To: <202678@nixpkgs.nixlore.dev>
References: <202678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202678/commits/63b9a1a94248a1ba1506d5a5d881fc029371db34
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b04fe397c6183f4749d4d8d0f853179051808bee)
---
 pkgs/development/tools/esbuild/netlify.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/esbuild/netlify.nix b/pkgs/development/tools/esbuild/netlify.nix
index 4c976b2c5c03..ddf5b301d345 100644
--- a/pkgs/development/tools/esbuild/netlify.nix
+++ b/pkgs/development/tools/esbuild/netlify.nix
@@ -17,7 +17,7 @@ buildGoModule rec {
   };
 
   vendorSha256 = "sha256-QPkBR+FscUc3jOvH7olcGUhM6OW4vxawmNJuRQxPuGs=";
-  
+
   passthru = {
     tests = {
       inherit netlify-cli;
