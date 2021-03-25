From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] isso: move cffi to nativeBuildInputs
Date: Thu, 25 Mar 2021 11:06:38 +0000
Message-ID: <117582.patch.c43d5d30f524@nixpkgs.nixlore.dev>
In-Reply-To: <117582@nixpkgs.nixlore.dev>
References: <117582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117582/commits/c43d5d30f5242f7b91f39854d62a5670b4325238
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's in setup_requires
---
 pkgs/servers/isso/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/isso/default.nix b/pkgs/servers/isso/default.nix
index 313c3354ad72..3338f8b2a84d 100644
--- a/pkgs/servers/isso/default.nix
+++ b/pkgs/servers/isso/default.nix
@@ -23,7 +23,7 @@ with python3Packages; buildPythonApplication rec {
     flask-caching
   ];
 
-  buildInputs = [
+  nativeBuildInputs = [
     cffi
   ];
 
