From: "Eric Dallo" <ericdallo06@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babashka: 0.4.5 -> 0.5.1
Date: Tue, 03 Aug 2021 22:12:39 +0000
Message-ID: <132604.patch.171310205991@nixpkgs.nixlore.dev>
In-Reply-To: <132604@nixpkgs.nixlore.dev>
References: <132604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132604/commits/171310205991acc7240eb01a07010dfc59edb047
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/clojure/babashka.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/babashka.nix b/pkgs/development/interpreters/clojure/babashka.nix
index 58ed4c689b14..1b6edcd1dd4b 100644
--- a/pkgs/development/interpreters/clojure/babashka.nix
+++ b/pkgs/development/interpreters/clojure/babashka.nix
@@ -2,17 +2,17 @@
 
 stdenv.mkDerivation rec {
   pname = "babashka";
-  version = "0.4.5";
+  version = "0.5.1";
 
   reflectionJson = fetchurl {
     name = "reflection.json";
     url = "https://github.com/babashka/${pname}/releases/download/v${version}/${pname}-${version}-reflection.json";
-    sha256 = "sha256-TVFdGFXclJE9GpolKzTGSmeianBdb2Yp3kbNUWlddPw=";
+    sha256 = "1mx89rrkxyn7s8nfif0564gjrpc299wzl0wfq9qx8blc6a1438a9";
   };
 
   src = fetchurl {
     url = "https://github.com/babashka/${pname}/releases/download/v${version}/${pname}-${version}-standalone.jar";
-    sha256 = "sha256-SnKs30c6VTp1yzW2Glooi6ghSUIZgF6nsob1hDljTA8=";
+    sha256 = "0rp6lam3psnk12j69z8qp1ixyp7zvvjahn18mvkmc38naml0p514";
   };
 
   dontUnpack = true;
