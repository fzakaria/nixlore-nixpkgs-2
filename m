From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmid: 1.8.1 -> 1.8.3
Date: Sat, 02 Apr 2022 19:25:07 +0000
Message-ID: <166958.patch.554fc3d6274d@nixpkgs.nixlore.dev>
In-Reply-To: <166958@nixpkgs.nixlore.dev>
References: <166958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166958/commits/554fc3d6274d7f63acea680e7f3e0bfbab3b798d
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gemini/gmid/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/gemini/gmid/default.nix b/pkgs/servers/gemini/gmid/default.nix
index b6ccbd1de704..3f4a440746ce 100644
--- a/pkgs/servers/gemini/gmid/default.nix
+++ b/pkgs/servers/gemini/gmid/default.nix
@@ -1,17 +1,17 @@
-{ lib, stdenv, fetchFromGitHub, bison, which, libressl, libevent }:
+{ lib, stdenv, fetchFromGitHub, bison, libressl, libevent }:
 
 stdenv.mkDerivation rec {
   pname = "gmid";
-  version = "1.8.1";
+  version = "1.8.3";
 
   src = fetchFromGitHub {
     owner = "omar-polo";
     repo = pname;
     rev = version;
-    hash = "sha256-XNif164C5b5sVsZW7sy0id4qM/mJzg3RhoHbwJuJqDk=";
+    hash = "sha256-vghoPsyGspPn22Kl61qiaALS2R243JSuS80uKFBHc9k=";
   };
 
-  nativeBuildInputs = [ bison which ];
+  nativeBuildInputs = [ bison ];
 
   buildInputs = [ libressl libevent ];
 
