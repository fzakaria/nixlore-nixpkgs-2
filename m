From: "Valentin Bruch" <46252273+stiglers-eponym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beamerpresenter: dual licensing
Date: Sat, 02 Apr 2022 15:37:40 +0000
Message-ID: <166932.patch.0377df4ca2f9@nixpkgs.nixlore.dev>
In-Reply-To: <166932@nixpkgs.nixlore.dev>
References: <166932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166932/commits/0377df4ca2f98bba0daa6e03e8ccd7fa009e768d
X-GitHub-Login: stiglers-eponym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: pacien <pacien@users.noreply.github.com>
---
 pkgs/applications/office/beamerpresenter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/beamerpresenter/default.nix b/pkgs/applications/office/beamerpresenter/default.nix
index ba2012e873d4..5f8d3adf8c2f 100644
--- a/pkgs/applications/office/beamerpresenter/default.nix
+++ b/pkgs/applications/office/beamerpresenter/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Modular multi screen pdf presentation viewer";
     homepage = "https://github.com/stiglers-eponym/BeamerPresenter";
-    license = licenses.agpl3Plus;
+    license = with licenses; [ agpl3 gpl3Plus ];
     platforms = platforms.all;
     maintainers = with maintainers; [ pacien ];
   };
