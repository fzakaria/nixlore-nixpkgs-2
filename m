From: "tuxa" <69870860+mrtuxa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update pkgs/development/libraries/concord/default.nix
Date: Wed, 29 Mar 2023 09:18:51 +0000
Message-ID: <223718.patch.58f6e870280b@nixpkgs.nixlore.dev>
In-Reply-To: <223718@nixpkgs.nixlore.dev>
References: <223718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223718/commits/58f6e870280b28ee8ad9d7739266b8fe670b9e91
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/development/libraries/concord/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/concord/default.nix b/pkgs/development/libraries/concord/default.nix
index fe41d522f14e..5cf8f19d9af1 100644
--- a/pkgs/development/libraries/concord/default.nix
+++ b/pkgs/development/libraries/concord/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     owner = "cogmasters";
     repo = "concord";
     rev = "v${version}";
-    sha256 = "sha256-+nuVyqA/V/J6DWAeIs9Pv90ry3px1gJsF460qvfSEH8=";
+    hash = "sha256-+nuVyqA/V/J6DWAeIs9Pv90ry3px1gJsF460qvfSEH8=";
   };
 
   buildInputs = [ curl ];
