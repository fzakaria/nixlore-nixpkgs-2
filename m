From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove trailing spaces
Date: Fri, 10 Dec 2021 08:54:16 +0000
Message-ID: <150016.patch.9b0cefdca796@nixpkgs.nixlore.dev>
In-Reply-To: <150016@nixpkgs.nixlore.dev>
References: <150016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150016/commits/9b0cefdca7963f8fe59af1903584453ca6807bff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kquickimageedit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kquickimageedit/default.nix b/pkgs/development/libraries/kquickimageedit/default.nix
index 24ee1357bcfd..1089c3ddf1f1 100644
--- a/pkgs/development/libraries/kquickimageedit/default.nix
+++ b/pkgs/development/libraries/kquickimageedit/default.nix
@@ -17,7 +17,7 @@ mkDerivation rec {
   };
 
   nativeBuildInputs = [ extra-cmake-modules ];
-  
+
   meta = with lib; {
     description = "Set of QtQuick components providing basic image editing capabilities";
     homepage = "https://invent.kde.org/libraries/kquickimageeditor";
