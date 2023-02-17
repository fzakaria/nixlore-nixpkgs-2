From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reportlab: Add trailing newline to default.nix
Date: Fri, 17 Feb 2023 08:20:14 +0000
Message-ID: <216761.patch.d628793c1fac@nixpkgs.nixlore.dev>
In-Reply-To: <216761@nixpkgs.nixlore.dev>
References: <216761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216761/commits/d628793c1fac536193400e6777c1b319beee301b
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: panicgh <79252025+panicgh@users.noreply.github.com>
---
 pkgs/development/python-modules/reportlab/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/reportlab/default.nix b/pkgs/development/python-modules/reportlab/default.nix
index 29c1fc3b3802..26d95d50f531 100644
--- a/pkgs/development/python-modules/reportlab/default.nix
+++ b/pkgs/development/python-modules/reportlab/default.nix
@@ -26,7 +26,6 @@ in buildPythonPackage rec {
   nativeCheckInputs = [ glibcLocales ];
 
   buildInputs = [ ft ];
-  
   propagatedBuildInputs = [ pillow ];
 
   postPatch = ''
