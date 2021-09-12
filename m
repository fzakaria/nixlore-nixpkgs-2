From: "David Reaver" <johndreaver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Format whitespace in arrays
Date: Sun, 12 Sep 2021 18:22:23 +0000
Message-ID: <137555.patch.2981dfe5e2b5@nixpkgs.nixlore.dev>
In-Reply-To: <137555@nixpkgs.nixlore.dev>
References: <137555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137555/commits/2981dfe5e2b55d15227294e213a09196879c6bce
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/wrapper-radian.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/wrapper-radian.nix b/pkgs/development/r-modules/wrapper-radian.nix
index 53324f2ffeec..b7ab787ddb85 100644
--- a/pkgs/development/r-modules/wrapper-radian.nix
+++ b/pkgs/development/r-modules/wrapper-radian.nix
@@ -4,9 +4,9 @@ runCommand "radian-wrapper" {
   preferLocalBuild = true;
   allowSubstitutes = false;
 
-  nativeBuildInputs = [makeWrapper];
+  nativeBuildInputs = [ makeWrapper ];
 
-  buildInputs = [R] ++ recommendedPackages ++ packages;
+  buildInputs = [ R ] ++ recommendedPackages ++ packages;
 }
 ''
 makeWrapper ${radian}/bin/radian $out/bin/radian \
