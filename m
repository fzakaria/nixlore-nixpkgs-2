From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.ihatemoney: 4.1.4 -> 4.1.5
Date: Fri, 21 Aug 2020 18:05:36 +0000
Message-ID: <95916.patch.0c36b32c1104@nixpkgs.nixlore.dev>
In-Reply-To: <95916@nixpkgs.nixlore.dev>
References: <95916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95916/commits/0c36b32c11047a5a4ccf0e9fab3c6dfbb2f9d2c3
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes CVE-2020-15120
---
 pkgs/development/python-modules/ihatemoney/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ihatemoney/default.nix b/pkgs/development/python-modules/ihatemoney/default.nix
index 102ab10421cb..93439e489538 100644
--- a/pkgs/development/python-modules/ihatemoney/default.nix
+++ b/pkgs/development/python-modules/ihatemoney/default.nix
@@ -33,13 +33,13 @@
 
 buildPythonPackage rec {
   pname = "ihatemoney";
-  version = "4.1.4";
+  version = "4.1.5";
 
   src = fetchFromGitHub {
     owner = "spiral-project";
     repo = pname;
     rev = version;
-    sha256 = "1k9pgjvhvmr9wh15zrsxi14cg1fvj41lz2pq9lm03crlxv0frbcm";
+    sha256 = "07lkc0rhj6f4fka4m1vimycjxa452d8wlclknviqz2566gnb998n";
   };
 
   postPatch = ''
