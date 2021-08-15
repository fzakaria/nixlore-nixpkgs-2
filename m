From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.google-resumable-media: 1.3.1 -> 1.3.3
Date: Sun, 15 Aug 2021 12:09:51 +0000
Message-ID: <134176.patch.b8bc5f202d00@nixpkgs.nixlore.dev>
In-Reply-To: <134176@nixpkgs.nixlore.dev>
References: <134176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134176/commits/b8bc5f202d0054cf8e0946f499d02cde8b35db08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-resumable-media/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-resumable-media/default.nix b/pkgs/development/python-modules/google-resumable-media/default.nix
index 77346282cd7d..817f3758c6fe 100644
--- a/pkgs/development/python-modules/google-resumable-media/default.nix
+++ b/pkgs/development/python-modules/google-resumable-media/default.nix
@@ -12,11 +12,11 @@
 
 buildPythonPackage rec {
   pname = "google-resumable-media";
-  version = "1.3.1";
+  version = "1.3.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1a1eb743d13f782d1405437c266b2c815ef13c2b141ba40835c74a3317539d01";
+    sha256 = "ce38555d250bd70b0c2598bf61e99003cb8c569b0176ec0e3f38b86f9ffff581";
   };
 
   propagatedBuildInputs = [ google-auth google-crc32c requests ];
