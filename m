From: "Daniel Ebbert" <debbert@uni-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Increase Qt version for owncloud-client to 5.15
Date: Fri, 27 Aug 2021 08:09:06 +0000
Message-ID: <135876.patch.4d7fff003b40@nixpkgs.nixlore.dev>
In-Reply-To: <135876@nixpkgs.nixlore.dev>
References: <135876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135876/commits/4d7fff003b40166174fe4ca9000d0937cda05588
X-GitHub-Login: ebbertd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6b6dbc117c2..6094698c2b5b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7885,7 +7885,7 @@ with pkgs;
 
   ovito = libsForQt5.callPackage ../applications/graphics/ovito { };
 
-  owncloud-client = libsForQt514.callPackage ../applications/networking/owncloud-client { };
+  owncloud-client = libsForQt515.callPackage ../applications/networking/owncloud-client { };
 
   oxefmsynth = callPackage ../applications/audio/oxefmsynth { };
 
