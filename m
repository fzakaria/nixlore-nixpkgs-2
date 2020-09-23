From: "Redvers Davies" <red@infect.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ponyc: 0.37.0
Date: Wed, 23 Sep 2020 14:33:19 +0000
Message-ID: <98568.patch.9ebddafb1bec@nixpkgs.nixlore.dev>
In-Reply-To: <98568@nixpkgs.nixlore.dev>
References: <98568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98568/commits/9ebddafb1bec72d9c63bf5c093e4e4712a3bcc24
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ponyc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
index 6c6fe59bedbc..146d7ba6e795 100644
--- a/pkgs/development/compilers/ponyc/default.nix
+++ b/pkgs/development/compilers/ponyc/default.nix
@@ -75,8 +75,8 @@ clangStdenv.mkDerivation ( rec {
 
 
   preBuild = ''
-    make libs 
-    make configure 
+    make libs
+    make configure
   '';
 
   makeFlags = [ "PONYC_VERSION=0.37.0" "prefix=${placeholder "out"}" ] ++ clangStdenv.lib.optionals clangStdenv.isDarwin [ "bits=64" ]
