From: "dantefromhell" <90508808+dantefromhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Version bump to 3.11 + edk2 fix
Date: Mon, 29 Nov 2021 22:42:28 +0000
Message-ID: <147948.patch.19045a3febde@nixpkgs.nixlore.dev>
In-Reply-To: <147948@nixpkgs.nixlore.dev>
References: <147948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147948/commits/19045a3febded6a5d9fca5cbc0166f3614fbfe0f
X-GitHub-Login: dantefromhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/quickemu/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
index 5e2e2324d753..8179fb9d3f8a 100644
--- a/pkgs/development/quickemu/default.nix
+++ b/pkgs/development/quickemu/default.nix
@@ -22,6 +22,7 @@
 let
   runtimePaths = [
     qemu
+    edk2
     gnugrep
     jq
     lsb-release
@@ -41,13 +42,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "quickemu";
-  version = "2.3.2";
+  version = "3.11";
 
   src = fetchFromGitHub {
     owner = "quickemu-project";
     repo = pname;
     rev = version;
-    sha256 = "sha256-15cilf7ccj88c9f4qw1b5mjzgi2f3c854b4xlz1k22xdlx8zwd3f";
+    sha256 = "sha256-1oCgUZ2YB4Ib+8Bhpw90bnRXrQz0Y+a6r/yUvPhOjvc=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
