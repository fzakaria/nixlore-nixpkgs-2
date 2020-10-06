From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] perlPackages: group aliases
Date: Tue, 06 Oct 2020 08:29:37 +0000
Message-ID: <99709.patch.725a65545ece@nixpkgs.nixlore.dev>
In-Reply-To: <99709@nixpkgs.nixlore.dev>
References: <99709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99709/commits/725a65545ece5d948c002af2c61ab35877c8f9fc
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ccce5be70d9e..2d765d5081df 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1189,8 +1189,6 @@ let
     };
   };
 
-  bignum = null; # part of Perl 5.30.3, 5.32.0, 5.33.1
-
   BitVector = buildPerlPackage {
     pname = "Bit-Vector";
     version = "7.4";
@@ -4348,8 +4346,6 @@ let
     };
   };
 
-  DataDumper = null; # part of Perl 5.30.3, 5.32.0, 5.33.1
-
   DataDumperConcise = buildPerlPackage {
     pname = "Data-Dumper-Concise";
     version = "2.023";
@@ -7216,8 +7212,6 @@ let
      };
   };
 
-  ExtUtilsManifest = null; # part of Perl 5.30.3, 5.32.0, 5.33.1
-
   ExtUtilsPkgConfig = buildPerlPackage {
     pname = "ExtUtils-PkgConfig";
     version = "1.16";
@@ -7935,8 +7929,6 @@ let
     };
   };
 
-  FileTemp = null; # part of Perl 5.30.3, 5.32.0, 5.33.1
-
   FileTouch = buildPerlPackage {
     pname = "File-Touch";
     version = "0.11";
@@ -11732,8 +11724,6 @@ let
      };
   };
 
-  MathBigRat = null; # part of Perl 5.30.3, 5.32.0, 5.33.1
-
   MathClipper = buildPerlModule {
     pname = "Math-Clipper";
     version = "1.29";
@@ -17676,8 +17666,6 @@ let
     propagatedBuildInputs = [ StatisticsDescriptive StatisticsDistributions ];
   };
 
-  Storable = null; # part of Perl 5.30.3, 5.32.0, 5.33.1
-
   StreamBuffered = buildPerlPackage {
     pname = "Stream-Buffered";
     version = "0.03";
@@ -20867,10 +20855,6 @@ let
     buildInputs = [ TestDifferences ];
   };
 
-  threadsshared = null; # part of Perl 5.30.3, 5.32.0, 5.33.1
-
-  ThreadQueue = null; # part of Perl 5.30.3, 5.32.0, 5.33.1
-
   Throwable = buildPerlPackage {
     pname = "Throwable";
     version = "0.200013";
@@ -22467,6 +22451,15 @@ let
   UnicodeCollate = null; # part of Perl 5.28
   ModuleCoreList = null; # part of Perl 5.28.2
 
+  bignum = null; # part of Perl 5.30.3
+  DataDumper = null; # part of Perl 5.30.3
+  ExtUtilsManifest = null; # part of Perl 5.30.3
+  FileTemp = null; # part of Perl 5.30.3
+  MathBigRat = null; # part of Perl 5.30.3
+  Storable = null; # part of Perl 5.30.3
+  threadsshared = null; # part of Perl 5.30.3
+  ThreadQueue = null; # part of Perl 5.30.3
+
   ArchiveZip_1_53 = self.ArchiveZip;
   Autobox = self.autobox;
   CommonSense = self.commonsense; # For backwards compatibility.
