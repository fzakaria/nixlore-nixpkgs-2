From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maude: update to version 3.2.1
Date: Mon, 14 Mar 2022 13:41:05 +0000
Message-ID: <164112.patch.d4930b603ce0@nixpkgs.nixlore.dev>
In-Reply-To: <164112@nixpkgs.nixlore.dev>
References: <164112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164112/commits/d4930b603ce0b9d6cccb9fbff23eb6bc72abb3a3
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/maude/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/maude/default.nix b/pkgs/development/interpreters/maude/default.nix
index 860f9ac3a5eb..21debacab239 100644
--- a/pkgs/development/interpreters/maude/default.nix
+++ b/pkgs/development/interpreters/maude/default.nix
@@ -4,11 +4,11 @@
 
 let
 
-  version = "3.1";
+  version = "3.2.1";
 
   fullMaude = fetchurl {
-    url = "http://maude.cs.illinois.edu/w/images/0/0a/Full-Maude-${version}.zip";
-    sha256 = "8b13af02c6243116c2ef9592622ecaa06d05dbe1dd6b1e595551ff33855948f2";
+    url = "http://maude.cs.illinois.edu/w/images/b/bc/Full-Maude-${version}.zip";
+    sha256 = "B1GzxGGSg7PwrfHDqsET8dQzSjyoWe0A1m3l9YV1Y+w=";
   };
 
 in
@@ -18,8 +18,8 @@ stdenv.mkDerivation {
   inherit version;
 
   src = fetchurl {
-    url = "http://maude.cs.illinois.edu/w/images/d/d3/Maude-${version}.tar.gz";
-    sha256 = "b112d7843f65217e3b5a9d40461698ef8dab7cbbe830af21216dfb924dc88a2f";
+    url = "https://github.com/SRI-CSL/Maude/archive/refs/tags/${version}.tar.gz";
+    sha256 = "Hs0ASz8cOo3BcTddjPihNRgE8rw0jFogeYnkTklM8Vk=";
   };
 
   nativeBuildInputs = [ unzip ];
