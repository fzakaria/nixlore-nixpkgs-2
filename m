From: "Dacio Romero" <dacioromero@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] remove outputs attr from syndom
Date: Sun, 19 Feb 2023 01:54:44 +0000
Message-ID: <217060.patch.6a234c11c06f@nixpkgs.nixlore.dev>
In-Reply-To: <217060@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060/commits/6a234c11c06fd4207adda322884a58203f8bf3be
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/syndom/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/syndom/default.nix b/pkgs/development/python-modules/syndom/default.nix
index 4e4da1794ee8..1d0b513be626 100644
--- a/pkgs/development/python-modules/syndom/default.nix
+++ b/pkgs/development/python-modules/syndom/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
 
   format = "other";
 
-  outputs = [ "out" "dev" ];
-
   src = fetchFromGitLab {
     owner = "gabmus";
     repo = "syndication-domination";
