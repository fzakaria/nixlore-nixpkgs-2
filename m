From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tremc: 0.9.1 -> 0.9.2
Date: Wed, 14 Oct 2020 07:18:21 +0000
Message-ID: <100479.patch.a92c678c3f8a@nixpkgs.nixlore.dev>
In-Reply-To: <100479@nixpkgs.nixlore.dev>
References: <100479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100479/commits/a92c678c3f8a94eb892acf5cc3fd005fc86b92d6
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/tremc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/p2p/tremc/default.nix b/pkgs/applications/networking/p2p/tremc/default.nix
index 37f2a3584ee2..0cb8b228e26d 100644
--- a/pkgs/applications/networking/p2p/tremc/default.nix
+++ b/pkgs/applications/networking/p2p/tremc/default.nix
@@ -10,15 +10,15 @@ let
     optional stdenv.isDarwin pbcopy
   );
 in
-python3Packages.buildPythonPackage rec {
-  version = "0.9.1";
+python3Packages.buildPythonApplication rec {
   pname = "tremc";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "tremc";
     repo = pname;
-    rev = "0.9.1";
-    sha256 = "1yhwvlcyv1s830p5a7q5x3mkb3mbvr5cn5nh7y62l5b6iyyynlvm";
+    rev = version;
+    sha256 = "1fqspp2ckafplahgba54xmx0sjidx1pdzyjaqjhz0ivh98dkx2n5";
   };
 
   buildInputs = with python3Packages; [
