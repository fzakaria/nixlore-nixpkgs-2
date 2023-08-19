From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] formatting fix
Date: Sat, 19 Aug 2023 06:13:41 +0000
Message-ID: <250115.patch.b76661ef5d1d@nixpkgs.nixlore.dev>
In-Reply-To: <250115@nixpkgs.nixlore.dev>
References: <250115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250115/commits/b76661ef5d1dc1882e46614b7e3542d680e71b00
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paddlepaddle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
index 647198bd33eb..b68c75d0c398 100644
--- a/pkgs/development/python-modules/paddlepaddle/default.nix
+++ b/pkgs/development/python-modules/paddlepaddle/default.nix
@@ -65,7 +65,7 @@ buildPythonPackage {
     }
     fixRunPath $out/${python.sitePackages}/paddle/fluid/libpaddle.so
   '';
-  
+
   nativeBuildInputs = [
     addOpenGLRunpath
   ];
