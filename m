From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/applications/misc/remarkable/rmview/default.nix
Date: Fri, 08 Jan 2021 17:28:49 +0000
Message-ID: <108798.patch.8b4e6094105f@nixpkgs.nixlore.dev>
In-Reply-To: <108798@nixpkgs.nixlore.dev>
References: <108798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108798/commits/8b4e6094105f882953cb9a41f0679c5301be4518
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/remarkable/rmview/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/remarkable/rmview/default.nix b/pkgs/applications/misc/remarkable/rmview/default.nix
index bbb926a68cdd..3aacfc6b26c4 100644
--- a/pkgs/applications/misc/remarkable/rmview/default.nix
+++ b/pkgs/applications/misc/remarkable/rmview/default.nix
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication rec {
   '';
 
   meta = with stdenv.lib; {
-    description = "A fast live viewer for reMarkable 1 and 2";
+    description = "Fast live viewer for reMarkable 1 and 2";
     homepage = "https://github.com/bordaigorl/rmview";
     license = licenses.gpl3;
     maintainers = [ maintainers.nickhu ];
