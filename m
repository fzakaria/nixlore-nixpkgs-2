From: "jali-clarke" <jinnah.ali-clarke@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nexus: 3.30.0-01 -> 3.32.0-03
Date: Fri, 01 Oct 2021 16:38:35 +0000
Message-ID: <140165.patch.cdfbd9ecdc2f@nixpkgs.nixlore.dev>
In-Reply-To: <140165@nixpkgs.nixlore.dev>
References: <140165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140165/commits/cdfbd9ecdc2fb31eced9cc424562a9b0d2f8545b
X-GitHub-Login: jali-clarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/repository-managers/nexus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/repository-managers/nexus/default.nix b/pkgs/development/tools/repository-managers/nexus/default.nix
index a3599d9ee9db..73bb7606c546 100644
--- a/pkgs/development/tools/repository-managers/nexus/default.nix
+++ b/pkgs/development/tools/repository-managers/nexus/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "nexus";
-  version = "3.30.0-01";
+  version = "3.32.0-03";
 
   src = fetchurl {
     url = "https://sonatype-download.global.ssl.fastly.net/nexus/3/nexus-${version}-unix.tar.gz";
-    sha256 = "sha256-axhuw1FNut+JqS1WCxyQmP08qh0tXn9UAvz2Gj1kGPs=";
+    sha256 = "17cgbpv1id4gbp3c42pqc3dxnh36cm1c77y7dysskyml4qfh5f7m";
   };
 
   preferLocalBuild = true;
