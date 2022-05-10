From: "Daniel Poelzleithner" <github@poelzi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rt-tests: style update
Date: Tue, 10 May 2022 12:14:15 +0000
Message-ID: <172330.patch.cd309d3d845f@nixpkgs.nixlore.dev>
In-Reply-To: <172330@nixpkgs.nixlore.dev>
References: <172330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172330/commits/cd309d3d845f1f931dda165514b61222bbe4c648
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mustafa Çalışkan <96225281+muscaln@users.noreply.github.com>
---
 pkgs/os-specific/linux/rt-tests/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rt-tests/default.nix b/pkgs/os-specific/linux/rt-tests/default.nix
index bf248b68abef..67e8c7b86a5c 100644
--- a/pkgs/os-specific/linux/rt-tests/default.nix
+++ b/pkgs/os-specific/linux/rt-tests/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ numactl python3 ];
 
-  makeFlags = [ "prefix=$(out)" "DESTDIR=" "PYLIB=$(out)/${pkgs.python3.sitePackages}" ];
+  makeFlags = [ "prefix=$(out)" "DESTDIR=" "PYLIB=$(out)/${python3.sitePackages}" ];
 
   postInstall = ''
     wrapProgram "$out/bin/determine_maximum_mpps.sh" --prefix PATH : $out/bin
