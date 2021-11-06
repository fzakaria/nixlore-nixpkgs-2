From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] rPackages.systemPipeShiny: requires home
Date: Sat, 06 Nov 2021 00:24:43 +0000
Message-ID: <144820.patch.952335745326@nixpkgs.nixlore.dev>
In-Reply-To: <144820@nixpkgs.nixlore.dev>
References: <144820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144820/commits/952335745326653bb1ed39d8a69ab42b84ae7ebe
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3ed386888fce..1413d1f93363 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -835,6 +835,7 @@ let
     "Rogue"
     "fixest"
     "paxtoolsr"
+    "systemPipeShiny"
   ];
 
   packagesToSkipCheck = [
