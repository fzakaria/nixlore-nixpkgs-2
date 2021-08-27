From: "Daniel Ebbert" <debbert@uni-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] owncloud-client: Switch to Qt version 5
Date: Fri, 27 Aug 2021 08:09:07 +0000
Message-ID: <135876.patch.b2201d23cc0c@nixpkgs.nixlore.dev>
In-Reply-To: <135876@nixpkgs.nixlore.dev>
References: <135876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135876/commits/b2201d23cc0c769d3fabbffbffe4a79c3223a8cc
X-GitHub-Login: ebbertd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6094698c2b5b..c7c1ae51ef89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7885,7 +7885,7 @@ with pkgs;
 
   ovito = libsForQt5.callPackage ../applications/graphics/ovito { };
 
-  owncloud-client = libsForQt515.callPackage ../applications/networking/owncloud-client { };
+  owncloud-client = libsForQt5.callPackage ../applications/networking/owncloud-client { };
 
   oxefmsynth = callPackage ../applications/audio/oxefmsynth { };
 
