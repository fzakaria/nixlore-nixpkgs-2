From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] correct license
Date: Fri, 08 Jan 2021 17:28:50 +0000
Message-ID: <108798.patch.5e94557c21c8@nixpkgs.nixlore.dev>
In-Reply-To: <108798@nixpkgs.nixlore.dev>
References: <108798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108798/commits/5e94557c21c8805cb6b6d85dc8110d01bf4b6e69
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remarkable/rmview/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/remarkable/rmview/default.nix b/pkgs/applications/misc/remarkable/rmview/default.nix
index 3aacfc6b26c4..878d7f80e2ef 100644
--- a/pkgs/applications/misc/remarkable/rmview/default.nix
+++ b/pkgs/applications/misc/remarkable/rmview/default.nix
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication rec {
   meta = with stdenv.lib; {
     description = "Fast live viewer for reMarkable 1 and 2";
     homepage = "https://github.com/bordaigorl/rmview";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
     maintainers = [ maintainers.nickhu ];
   };
 }
