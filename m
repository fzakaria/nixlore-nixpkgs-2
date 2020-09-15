From: "LeUlukai" <le.ulukai@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texstudio: 3.0.0 -> 3.0.1
Date: Tue, 15 Sep 2020 18:56:25 +0000
Message-ID: <98068.patch.c35b6b3b5c57@nixpkgs.nixlore.dev>
In-Reply-To: <98068@nixpkgs.nixlore.dev>
References: <98068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98068/commits/c35b6b3b5c577a449adfa47d5fc7f828eba6b41c
X-GitHub-Login: LeUlukai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/texstudio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/texstudio/default.nix b/pkgs/applications/editors/texstudio/default.nix
index 8f7e18a35c50..7f92c4d492cb 100644
--- a/pkgs/applications/editors/texstudio/default.nix
+++ b/pkgs/applications/editors/texstudio/default.nix
@@ -3,13 +3,13 @@
 
 mkDerivation rec {
   pname = "texstudio";
-  version = "3.0.0";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "${pname}-org";
     repo = pname;
     rev = version;
-    sha256 = "1663lgl30698awa7fjplr8rjnf6capqvf8z80lzlnkfl5m9ph0jb";
+    sha256 = "18ad85y4hrsvp7gs50dfg08cz40vbakb9hs8gw4cvi7r17vds5ar";
   };
 
   nativeBuildInputs = [ qmake wrapQtAppsHook pkgconfig ];
