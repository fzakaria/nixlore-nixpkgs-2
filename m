From: =?utf-8?q?K=C3=A9vin_Unger?= <kevin.unger@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pkgs/games/cockatrice: Release 2.7.5 -> 2.8.0
Date: Sat, 06 Feb 2021 20:16:41 +0000
Message-ID: <112197.patch.84c13902504e@nixpkgs.nixlore.dev>
In-Reply-To: <112197@nixpkgs.nixlore.dev>
References: <112197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112197/commits/84c13902504e76a9627a323725cf1e6da0dac617
X-GitHub-Login: kevung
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
