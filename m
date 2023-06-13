From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Update pkgs/development/tools/npm-check/default.nix
Date: Tue, 13 Jun 2023 08:16:17 +0000
Message-ID: <237510.patch.206c6e5bc307@nixpkgs.nixlore.dev>
In-Reply-To: <237510@nixpkgs.nixlore.dev>
References: <237510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237510/commits/206c6e5bc30702ee1f1267bbb72792cbaeb80b42
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/tools/npm-check/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/npm-check/default.nix b/pkgs/development/tools/npm-check/default.nix
index 112cce25ca2c..5474a97fdcd9 100644
--- a/pkgs/development/tools/npm-check/default.nix
+++ b/pkgs/development/tools/npm-check/default.nix
@@ -10,7 +10,7 @@ buildNpmPackage rec {
   src = fetchFromGitHub {
     owner = "dylang";
     repo = pname;
-    rev = "v" + (toString version);
+    rev = "v${version}"
     hash = "sha256-F7bMvGqOxJzoaw25VR6D90UNwT8HxZ4PZhhQEvQFDn4=";
   };
 
