From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/applications/misc/remarkable/rmview/default.nix
Date: Fri, 08 Jan 2021 17:28:51 +0000
Message-ID: <108798.patch.1ad9e6b966bc@nixpkgs.nixlore.dev>
In-Reply-To: <108798@nixpkgs.nixlore.dev>
References: <108798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108798/commits/1ad9e6b966bc36cd7a9a21cf5128023ccceb17ff
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ben Siraphob <bensiraphob@gmail.com>
---
 pkgs/applications/misc/remarkable/rmview/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/remarkable/rmview/default.nix b/pkgs/applications/misc/remarkable/rmview/default.nix
index 878d7f80e2ef..cf6aebeba963 100644
--- a/pkgs/applications/misc/remarkable/rmview/default.nix
+++ b/pkgs/applications/misc/remarkable/rmview/default.nix
@@ -22,7 +22,7 @@ python3Packages.buildPythonApplication rec {
     wrapQtApp "$out/bin/rmview"
   '';
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "Fast live viewer for reMarkable 1 and 2";
     homepage = "https://github.com/bordaigorl/rmview";
     license = licenses.gpl3Only;
