From: "Petter S. Storvik" <petterstorvik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libplctag: fix incorrect spelling of repo
Date: Tue, 16 Mar 2021 21:10:14 +0000
Message-ID: <116552.patch.e1f5932aac0e@nixpkgs.nixlore.dev>
In-Reply-To: <116552@nixpkgs.nixlore.dev>
References: <116552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116552/commits/e1f5932aac0e9373d78c8199bcd8a42026e9fe9d
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/libplctag/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libplctag/default.nix b/pkgs/development/libraries/libplctag/default.nix
index b7249f364e24..ba39926576dd 100644
--- a/pkgs/development/libraries/libplctag/default.nix
+++ b/pkgs/development/libraries/libplctag/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "libplctag";
-    repo = "libpcltag";
+    repo = "libplctag";
     rev = "v${version}";
     sha256 = "0brmzr863chybm5y0q5hld5mhf6kx0bl4dddr7j69adlraak7x6s";
   };
