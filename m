From: "Erik Rodriguez" <erik@rodgz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mopidy-tidal: drop myself (rodrgz) as maintainer
Date: Sun, 03 Sep 2023 23:17:24 +0000
Message-ID: <253197.patch.69bd38ca882d@nixpkgs.nixlore.dev>
In-Reply-To: <253197@nixpkgs.nixlore.dev>
References: <253197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253197/commits/69bd38ca882dab3b659a4c504ab42ab008a878cc
X-GitHub-Login: rodrgz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/tidal.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/mopidy/tidal.nix b/pkgs/applications/audio/mopidy/tidal.nix
index 9c1816e7b80c5..4b485ba3886b2 100644
--- a/pkgs/applications/audio/mopidy/tidal.nix
+++ b/pkgs/applications/audio/mopidy/tidal.nix
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication rec {
     description = "Mopidy extension for playing music from Tidal";
     homepage = "https://github.com/tehkillerbee/mopidy-tidal";
     license = licenses.mit;
-    maintainers = [ maintainers.rodrgz ];
+    maintainers = [ ];
   };
 }
 
