From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] rPackages.proj4: mark as broken
Date: Tue, 12 Oct 2021 03:24:08 +0000
Message-ID: <141317.patch.7af21117921c@nixpkgs.nixlore.dev>
In-Reply-To: <141317@nixpkgs.nixlore.dev>
References: <141317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141317/commits/7af21117921c5d7ce77f122ba8975782022fd3c5
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f75928372044..1669162c5295 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -737,6 +737,7 @@ let
     "av"
     "rgl"
     "NetLogoR"
+    "proj4"
     "x13binary"
   ];
 
@@ -1064,6 +1065,7 @@ let
         sha256 = "sha256-3UI60n49xuX6LniHpTLOUSsHCEAQ7f1FMBVH0jNlW60=";
       }) ];
     });
+
   };
 in
   self
