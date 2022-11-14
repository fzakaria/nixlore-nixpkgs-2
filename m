From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qownnotes: update hash to upstream provided format
Date: Mon, 14 Nov 2022 20:27:45 +0000
Message-ID: <201233.patch.1a97c5c3310e@nixpkgs.nixlore.dev>
In-Reply-To: <201233@nixpkgs.nixlore.dev>
References: <201233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201233/commits/1a97c5c3310e4141e704e6d26e4e81ee547f84c5
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that we can get the checksum from upstream with the curl command in
the comment.

No rebuild.
---
 pkgs/applications/office/qownnotes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
index b4addd5cff2d..8b41747fd30d 100644
--- a/pkgs/applications/office/qownnotes/default.nix
+++ b/pkgs/applications/office/qownnotes/default.nix
@@ -11,7 +11,7 @@ mkDerivation rec {
     url = "https://download.tuxfamily.org/${pname}/src/${pname}-${version}.tar.xz";
     # Fetch the checksum of current version with curl:
     # curl https://download.tuxfamily.org/qownnotes/src/qownnotes-<version>.tar.xz.sha256
-    hash = "sha256-oZLbplYn1AYCv/fPb2dotpQeb8MITx7F5Tc4Wxd65Ew=";
+    sha256 = "a192dba65627d40602bff7cf6f6768b6941e6fc3084f1ec5e537385b177ae44c";
   };
 
   nativeBuildInputs = [ qmake qttools ];
