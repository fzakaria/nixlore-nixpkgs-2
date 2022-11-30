From: "David Reaver" <johndreaver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Format whitespace in arrays
Date: Wed, 30 Nov 2022 08:36:20 +0000
Message-ID: <203725.patch.ed9694cefbb0@nixpkgs.nixlore.dev>
In-Reply-To: <203725@nixpkgs.nixlore.dev>
References: <203725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203725/commits/ed9694cefbb08e5f413396af26e569f8cd81f6d9
X-GitHub-Login: TTTPOB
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
