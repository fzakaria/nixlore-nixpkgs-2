From: "Sebastian Olsson" <sebelino7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] citra: 2020-03-21 -> 2020-12-07
Date: Mon, 14 Dec 2020 17:34:45 +0000
Message-ID: <106915.patch.f35820f8946e@nixpkgs.nixlore.dev>
In-Reply-To: <106915@nixpkgs.nixlore.dev>
References: <106915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106915/commits/f35820f8946ef74006bb51444027f3475c5b31bf
X-GitHub-Login: Sebelino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bump, comes with support for save states and other improvements.
---
 pkgs/misc/emulators/citra/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
index efe4770a7b00..05e271e25595 100644
--- a/pkgs/misc/emulators/citra/default.nix
+++ b/pkgs/misc/emulators/citra/default.nix
@@ -2,13 +2,13 @@
 
 mkDerivation {
   pname = "citra";
-  version = "2020-03-21";
+  version = "2020-12-07";
 
   # Submodules
   src = fetchgit {
     url = "https://github.com/citra-emu/citra";
-    rev = "8722b970c52f2c0d8e82561477edb62a53ae9dbb";
-    sha256 = "0c1zn1f84h4f6n6p0aqz905yvv5qpdmkj2z58yla6bfgbzabfyrj";
+    rev = "3f13e1cc2419fac837952c44d7be9db78b054a2f";
+    sha256 = "1bbg8cwrgncmcavqpj3yp4dbfkip1i491krp6dcpgvsd5yfr7f0v";
   };
 
   enableParallelBuilding = true;
