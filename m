From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/36] Use tag instead of commit hash in field 'rev'
Date: Sun, 24 May 2020 10:51:50 +0000
Message-ID: <88767.patch.a0ef9aaefc7e@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/a0ef9aaefc7ea1a0cdf3e875cdd11fa0bcc470be
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/feedbackd/default.nix        | 4 ++--
 pkgs/applications/misc/phoc/default.nix             | 2 +-
 pkgs/applications/misc/squeekboard/default.nix      | 2 +-
 pkgs/applications/window-managers/phosh/default.nix | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
index 27af14ed337e..ecd1f1f8df19 100644
--- a/pkgs/applications/misc/feedbackd/default.nix
+++ b/pkgs/applications/misc/feedbackd/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "feedbackd";
-  version = "v0.0.0+git20200420";
+  version = "0.0.0+git20200420";
 
   src = fetchFromGitLab {
     domain = "source.puri.sm";
     owner = "Librem5";
     repo = pname;
-    rev = "fd5e63c0a0c1b9296249d517c6849402a3a3ca10";
+    rev = "v${version}";
     sha256 = "0glzc284wbvwvax52lp6sqr4whhpbqrkn8isidlqz1yrag3phfv9";
   };
 
diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
index 724823917b20..d42219c91c4f 100644
--- a/pkgs/applications/misc/phoc/default.nix
+++ b/pkgs/applications/misc/phoc/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     domain = "source.puri.sm";
     owner = "Librem5";
     repo = pname;
-    rev = "3d68b091d0075bd549f6fbb84d6c152f01a2354e";
+    rev = "v${version}";
     sha256 = "1007kxap87h1bi79sz45lfb478d93pq0676cr5rnhbanljm1n28n";
   };
 
diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
index 99a383f994bc..b9d0fbf8f506 100644
--- a/pkgs/applications/misc/squeekboard/default.nix
+++ b/pkgs/applications/misc/squeekboard/default.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage rec {
     domain = "source.puri.sm";
     owner = "Librem5";
     repo = pname;
-    rev = "334898c5a5d45a5883654b4f2f07f28ac8f2bfc4";
+    rev = "v${version}";
     sha256 = "1nrihpffr91p3ipif5k5z9vcvkwxk6qy8hp93w13s7gnwl2g93hx";
   };
 
diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
index 6fa0312f2077..5b80e028a7d2 100644
--- a/pkgs/applications/window-managers/phosh/default.nix
+++ b/pkgs/applications/window-managers/phosh/default.nix
@@ -64,7 +64,7 @@ in stdenv.mkDerivation rec {
     domain = "source.puri.sm";
     owner = "Librem5";
     repo = pname;
-    rev = "cf51f31039d0781d965e9d57455786e635a0660d";
+    rev = "v${version}";
     sha256 = "07fw1310y5r3kgcry6ac1j2p4v2lkjy3pwxw2hkaqf67whnsh95i";
   };
 
