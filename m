From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/applications/video/natron/default.nix
Date: Thu, 29 Apr 2021 22:20:41 +0000
Message-ID: <121212.patch.2275ca80a8ac@nixpkgs.nixlore.dev>
In-Reply-To: <121212@nixpkgs.nixlore.dev>
References: <121212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121212/commits/2275ca80a8ac2b214b44f6e16752f8fd749aa9ef
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/natron/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
index 052d59cbb1d3..4195239b86f9 100644
--- a/pkgs/applications/video/natron/default.nix
+++ b/pkgs/applications/video/natron/default.nix
@@ -126,5 +126,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2Plus;
     maintainers = with maintainers; [ puffnfresh vojta001 ];
     platforms = platforms.linux;
+    broken = stdenv.isAarch64;
   };
 }
