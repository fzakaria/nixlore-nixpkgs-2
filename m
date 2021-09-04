From: "Katharina Fey" <kookie@spacekookie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zef: 0.11.10 -> 0.11.11
Date: Sat, 04 Sep 2021 17:29:43 +0000
Message-ID: <136710.patch.afc2d01372b8@nixpkgs.nixlore.dev>
In-Reply-To: <136710@nixpkgs.nixlore.dev>
References: <136710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136710/commits/afc2d01372b8a8dd49508e90bd254b0d13031268
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/zef.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/rakudo/zef.nix b/pkgs/development/interpreters/rakudo/zef.nix
index c5b622d2761f..b8cfd5a339a5 100644
--- a/pkgs/development/interpreters/rakudo/zef.nix
+++ b/pkgs/development/interpreters/rakudo/zef.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "zef";
-  version = "0.11.10";
+  version = "0.11.11";
 
   src = fetchFromGitHub {
     owner = "ugexe";
     repo = "zef";
     rev = "v${version}";
-    sha256 = "sha256-snnvREM2RLssmE55Ea0Imcw12pmyD6+/11ZXmmUY36U=";
+    sha256 = "0jx0jj9rb01x8nv38j4wvcn2d7an1q7iznnm40wdzyn7hffsiq10";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -30,6 +30,6 @@ stdenv.mkDerivation rec {
     homepage    = "https://github.com/ugexe/zef";
     license     = licenses.artistic2;
     platforms   = platforms.unix;
-    maintainers = with maintainers; [ sgo ];
+    maintainers = with maintainers; [ sgo spacekookie ];
   };
 }
