From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-manager: 2020-03-17 -> 2020-11-02
Date: Mon, 02 Nov 2020 23:24:58 +0000
Message-ID: <102549.patch.fcdbd60f2d4d@nixpkgs.nixlore.dev>
In-Reply-To: <102549@nixpkgs.nixlore.dev>
References: <102549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102549/commits/fcdbd60f2d4d606eb80ef116d9a349be9fc51e88
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update home-manager to its release-20.09 branch, so that users don't run
into issues due to the removal of `loaOf`.
---
 pkgs/tools/package-management/home-manager/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/package-management/home-manager/default.nix b/pkgs/tools/package-management/home-manager/default.nix
index e569d5a3de9b..da804d86ecb8 100644
--- a/pkgs/tools/package-management/home-manager/default.nix
+++ b/pkgs/tools/package-management/home-manager/default.nix
@@ -6,13 +6,13 @@
 stdenv.mkDerivation rec {
 
   pname = "home-manager";
-  version = "2020-03-17";
+  version = "2020-11-02";
 
   src = fetchFromGitHub {
-    owner = "rycee";
+    owner = "nix-community";
     repo = "home-manager";
-    rev = "5969551a5cc52f9470b5ff5ca01327bf4bda82c1";
-    sha256 = "0f4kz83a1kp3ci8zi5hvp8fp34wi73arpykl4d9vlywdk6w36bnd";
+    rev = "612afee126c664121cb8bc071b999696513df808";
+    sha256 = "0jmdl0yfx9cl1fpq3l8j3iccdyzwqpqnywl91ar358wwcdq0mi1c";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "A user environment configurator";
-    homepage = "https://rycee.gitlab.io/home-manager/";
+    homepage = "https://nix-community.github.io/home-manager/";
     platforms = platforms.unix;
     license = licenses.mit;
   };
