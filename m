From: "Drew Haven" <drew.haven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockatrice: 2020-08-23-Release-2.7.5 -> 2021-01-26-Release-2.8.0
Date: Fri, 26 Feb 2021 17:58:16 +0000
Message-ID: <114492.patch.c18c9e0a366c@nixpkgs.nixlore.dev>
In-Reply-To: <114492@nixpkgs.nixlore.dev>
References: <114492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114492/commits/c18c9e0a366c93db4b390bc71305f9ac4c27fa56
X-GitHub-Login: periodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cockatrice/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/cockatrice/default.nix b/pkgs/games/cockatrice/default.nix
index a657913aad76..cb51489de9c1 100644
--- a/pkgs/games/cockatrice/default.nix
+++ b/pkgs/games/cockatrice/default.nix
@@ -4,13 +4,13 @@
 
 mkDerivation rec {
   pname = "cockatrice";
-  version = "2020-08-23-Release-2.7.5";
+  version = "2021-01-26-Release-2.8.0";
 
   src = fetchFromGitHub {
     owner = "Cockatrice";
     repo = "Cockatrice";
     rev = version;
-    sha256 = "1yaxm7q0ja3rgx197hh8ynjc6ncc4hm0qdn9v7f0l4fbv0bdpv34";
+    sha256 = "0q8ffcklb2b7hcqhy3d2f9kz9aw22pp04pc9y4sslyqmf17pwnz9";
   };
 
   buildInputs = [
