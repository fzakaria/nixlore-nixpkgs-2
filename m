From: "Michael Francis" <edude03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/powerline/default.nix
Date: Tue, 09 Feb 2021 21:06:40 +0000
Message-ID: <112584.patch.5c53c07528c3@nixpkgs.nixlore.dev>
In-Reply-To: <112584@nixpkgs.nixlore.dev>
References: <112584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112584/commits/5c53c07528c3eb1d357e1ee707f68873681f546d
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/powerline/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/powerline/default.nix b/pkgs/development/python-modules/powerline/default.nix
index 27f598489c2b..1ad17d0459dd 100644
--- a/pkgs/development/python-modules/powerline/default.nix
+++ b/pkgs/development/python-modules/powerline/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     hglib
     pygit2
     pyuv
-  ] ++ lib.optionals (!stdenv.isDarwin) i3ipc;
+  ] ++ lib.optionals (!stdenv.isDarwin) [ i3ipc ];
 
   # tests are travis-specific
   doCheck = false;
