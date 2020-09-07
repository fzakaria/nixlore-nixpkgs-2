From: "Juan Pablo Gomez Uribe" <juan_pablo_gomez@epam.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] x265: 3.2 -> 3.4
Date: Mon, 07 Sep 2020 10:01:36 +0000
Message-ID: <97344.patch.64b54561ad75@nixpkgs.nixlore.dev>
In-Reply-To: <97344@nixpkgs.nixlore.dev>
References: <97344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97344/commits/64b54561ad75060e18cf7e2dee7a98c6c4cb91e3
X-GitHub-Login: jpgu-epam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/x265/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
index 82cbd2e36454..d40f477002b0 100644
--- a/pkgs/development/libraries/x265/default.nix
+++ b/pkgs/development/libraries/x265/default.nix
@@ -28,7 +28,7 @@ let
   src = fetchFromGitHub {
     owner  = "videolan";
     repo   = "x265";
-    rev    = "${version}";
+    rev    = version;
     sha256 = "048c906xpp3m12m2xnb6zf2y39milxajp2n0kffa41pdya3zqn95";
   };
 
