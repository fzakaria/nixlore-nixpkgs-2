From: "Matt Christ" <matt@christ.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cemu: mark as broken on darwin
Date: Sat, 06 Nov 2021 15:08:09 +0000
Message-ID: <144889.patch.3e75dbfbeac0@nixpkgs.nixlore.dev>
In-Reply-To: <144889@nixpkgs.nixlore.dev>
References: <144889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144889/commits/3e75dbfbeac0b199bea3334576f54d24c230f0f1
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/144889#issuecomment-962469610
---
 pkgs/applications/science/math/cemu/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/math/cemu/default.nix b/pkgs/applications/science/math/cemu/default.nix
index 6144506c7ee6..35b9200a4774 100644
--- a/pkgs/applications/science/math/cemu/default.nix
+++ b/pkgs/applications/science/math/cemu/default.nix
@@ -52,5 +52,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3;
     maintainers = with maintainers; [ luc65r ];
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    broken = stdenv.isDarwin;
   };
 }
