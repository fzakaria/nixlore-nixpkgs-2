From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update qt.nix
Date: Sun, 30 Aug 2020 13:44:04 +0000
Message-ID: <96678.patch.c90fc97bedfc@nixpkgs.nixlore.dev>
In-Reply-To: <96678@nixpkgs.nixlore.dev>
References: <96678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96678/commits/c90fc97bedfc64fe5982c865c1d0a88992812e67
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/qt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/qt.nix b/pkgs/applications/editors/neovim/qt.nix
index 90ffb96dcb57..a9c847d07d7e 100644
--- a/pkgs/applications/editors/neovim/qt.nix
+++ b/pkgs/applications/editors/neovim/qt.nix
@@ -38,7 +38,7 @@ let
 
     meta = with stdenv.lib; {
       description = "Neovim client library and GUI, in Qt5";
-      homepage = https://github.com/equalsraf/neovim-qt; 
+      homepage = https://github.com/equalsraf/neovim-qt;
       license     = licenses.isc;
       maintainers = with maintainers; [ peterhoeg ];
       inherit (neovim.meta) platforms;
