From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mldoc: 1.4.8 -> 1.4.9
Date: Sat, 01 Oct 2022 14:08:40 +0000
Message-ID: <193911.patch.779fd80116e3@nixpkgs.nixlore.dev>
In-Reply-To: <193911@nixpkgs.nixlore.dev>
References: <193911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193911/commits/779fd80116e3faf418034e9ef367134c7b325d1e
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mldoc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mldoc/default.nix b/pkgs/development/ocaml-modules/mldoc/default.nix
index a422f7ab99b7..ef40a07628a6 100644
--- a/pkgs/development/ocaml-modules/mldoc/default.nix
+++ b/pkgs/development/ocaml-modules/mldoc/default.nix
@@ -28,7 +28,7 @@ let
 in
 buildDunePackage rec {
   pname = "mldoc";
-  version = "1.4.8";
+  version = "1.4.9";
 
   minimalOCamlVersion = "4.10";
 
@@ -36,7 +36,7 @@ buildDunePackage rec {
     owner = "logseq";
     repo = "mldoc";
     rev = "v${version}";
-    sha256 = "sha256-263/TQ8+Ihv6bCWnq4hA5Yk6mtokb3312dJrJ8U1QQs=";
+    sha256 = "sha256-jKZ4ejskngXb03EnHBlqRKC5xeNHJ32n73y1zQP9CiM=";
   };
 
   buildInputs = [
