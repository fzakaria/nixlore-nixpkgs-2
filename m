From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/libraries/libctemplate/default.nix
Date: Tue, 22 Dec 2020 21:07:34 +0000
Message-ID: <107423.patch.b53d5697976f@nixpkgs.nixlore.dev>
In-Reply-To: <107423@nixpkgs.nixlore.dev>
References: <107423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107423/commits/b53d5697976ff3dc47928e5a521fefc892051dd2
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libctemplate/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/libctemplate/default.nix b/pkgs/development/libraries/libctemplate/default.nix
index 29da6d51a065..b571e816fc40 100644
--- a/pkgs/development/libraries/libctemplate/default.nix
+++ b/pkgs/development/libraries/libctemplate/default.nix
@@ -2,7 +2,6 @@
 
 stdenv.mkDerivation rec {
   pname = "ctemplate";
-
   version = "2.4";
 
   src = fetchFromGitHub {
