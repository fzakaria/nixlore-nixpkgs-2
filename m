From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reportlab: Add trailing newline to default.nix
Date: Sun, 02 Apr 2023 01:05:29 +0000
Message-ID: <224298.patch.521a2d1ce937@nixpkgs.nixlore.dev>
In-Reply-To: <224298@nixpkgs.nixlore.dev>
References: <224298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224298/commits/521a2d1ce937e6b35edddda36a64245837f939d1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: panicgh <79252025+panicgh@users.noreply.github.com>
(cherry picked from commit d628793c1fac536193400e6777c1b319beee301b)
---
 pkgs/development/python-modules/reportlab/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/reportlab/default.nix b/pkgs/development/python-modules/reportlab/default.nix
index c3025b6b6f7c..66f6e972bceb 100644
--- a/pkgs/development/python-modules/reportlab/default.nix
+++ b/pkgs/development/python-modules/reportlab/default.nix
@@ -26,7 +26,6 @@ in buildPythonPackage rec {
   checkInputs = [ glibcLocales ];
 
   buildInputs = [ ft ];
-  
   propagatedBuildInputs = [ pillow ];
 
   postPatch = ''
