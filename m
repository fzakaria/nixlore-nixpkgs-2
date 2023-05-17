From: "Andreas Vollert" <acv@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isabelle-linter: unstable-2022-09-05 -> 1.2.1
Date: Wed, 17 May 2023 16:01:09 +0000
Message-ID: <232456.patch.44110aeb1198@nixpkgs.nixlore.dev>
In-Reply-To: <232456@nixpkgs.nixlore.dev>
References: <232456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232456/commits/44110aeb1198882555abc0084c9bb743d48574fa
X-GitHub-Login: hydrogenoxide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/isabelle/components/isabelle-linter.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/isabelle/components/isabelle-linter.nix b/pkgs/applications/science/logic/isabelle/components/isabelle-linter.nix
index 565537cf439c..d5d71a95e374 100644
--- a/pkgs/applications/science/logic/isabelle/components/isabelle-linter.nix
+++ b/pkgs/applications/science/logic/isabelle/components/isabelle-linter.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "isabelle-linter";
-  version = "unstable-2022-09-05";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "isabelle-prover";
     repo = "isabelle-linter";
-    rev = "0424fc05426d5f7a23adf19ad08c690c17184e86";
-    sha256 = "02afbgmi195ibichjkpni2wjgjkszv7i6qkmmprwrmb4jd2wdvd5";
+    rev = "Isabelle2022-v${version}";
+    sha256 = "sha256-qlojNCsm3/49TtAVq6J31BbQipdIoDcn71pBotZyquY=";
   };
 
   nativeBuildInputs = [ isabelle ];
