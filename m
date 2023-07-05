From: "Stig Brautaset" <stig@circleci.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] perlPackages.FileLoadLines: 1.01 -> 1.021
Date: Wed, 05 Jul 2023 10:20:21 +0000
Message-ID: <241657.patch.1702b6ec8d74@nixpkgs.nixlore.dev>
In-Reply-To: <241657@nixpkgs.nixlore.dev>
References: <241657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241657/commits/1702b6ec8d74a07f21ab33ece3d2a07ca619ea5f
X-GitHub-Login: stig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 4439ec722fd8..3f423a06e865 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -9475,10 +9475,10 @@ with self; {
 
   FileLoadLines = buildPerlPackage {
     pname = "File-LoadLines";
-    version = "1.01";
+    version = "1.021";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JV/JV/File-LoadLines-1.01.tar.gz";
-      hash = "sha256-boxuaqSffLmY+r+5ZqSZK7DGLxzT49chNaMRVoNGWdE=";
+      url = "mirror://cpan/authors/id/J/JV/JV/File-LoadLines-1.021.tar.gz";
+      hash = "sha256-mOQS98aSYRNPNLh4W926sxVrj0UlU9u1tWytaDuG//A=";
     };
     buildInputs = [ TestException ];
     meta = {
