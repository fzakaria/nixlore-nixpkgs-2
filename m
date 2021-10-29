From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python38Packages.pex: 2.1.53 -> 2.1.54
Date: Fri, 29 Oct 2021 15:33:10 +0000
Message-ID: <143683.patch.f048f4a32990@nixpkgs.nixlore.dev>
In-Reply-To: <143683@nixpkgs.nixlore.dev>
References: <143683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143683/commits/f048f4a329900a2494f732d893fdff32eafa5626
X-GitHub-Login: osintowl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
index f89132ac30f2..92ea0ddfca9a 100644
--- a/pkgs/development/python-modules/pex/default.nix
+++ b/pkgs/development/python-modules/pex/default.nix
@@ -6,12 +6,12 @@
 
 buildPythonPackage rec {
   pname = "pex";
-  version = "2.1.53";
+  version = "2.1.54";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "802cd39468b4bf27ff23d9911f76a6c66689cc906e12b9102aeace6491a8d084";
+    sha256 = "5878d97e4b6df920cb7b4a45254501746945193289c934c707e36107594c0982";
   };
 
   nativeBuildInputs = [
