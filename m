From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update maven hashes
Date: Tue, 08 Aug 2023 12:45:32 +0000
Message-ID: <247936.patch.30631869d801@nixpkgs.nixlore.dev>
In-Reply-To: <247936@nixpkgs.nixlore.dev>
References: <247936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247936/commits/30631869d801e4ec693abccf65518b1d039f5165
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/tango-controls/astor.nix | 2 +-
 pkgs/applications/system/tango-controls/jive.nix  | 2 +-
 pkgs/applications/system/tango-controls/pogo.nix  | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/system/tango-controls/astor.nix b/pkgs/applications/system/tango-controls/astor.nix
index d3fce9598a64..f7ebb9345e32 100644
--- a/pkgs/applications/system/tango-controls/astor.nix
+++ b/pkgs/applications/system/tango-controls/astor.nix
@@ -17,7 +17,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-XqZMIYtpGv9jpS3l1OD1BPzeeH+RDZImfzemrktRRrQ=";
   };
 
-  mvnHash = "sha256-w37+COCV5Rs/9ayCypa4x3LWHqzq1kaYBoM64kSaPfk=";
+  mvnHash = "sha256-3ahyxk5UbTCkb8e+P1PS2uwDzt1f8HbdzAT2wjFL7OA=";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/applications/system/tango-controls/jive.nix b/pkgs/applications/system/tango-controls/jive.nix
index 7d4dd65aeee2..c6df9b626958 100644
--- a/pkgs/applications/system/tango-controls/jive.nix
+++ b/pkgs/applications/system/tango-controls/jive.nix
@@ -15,7 +15,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-TyCCD//b71XI28O3R0WFeRXu4H5/e0H+WF8MI3Yvvnc=";
   };
 
-  mvnHash = "sha256-caLHQfBE5Kn351wkkFtmr7rQz9eT76H7BbTzS47dqx8=";
+  mvnHash = "sha256-qKUTqT9r9gW+WIAjEldGRg9i/FqTxIkMnt2si9RW+nc=";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/applications/system/tango-controls/pogo.nix b/pkgs/applications/system/tango-controls/pogo.nix
index 598e3086f578..f5449758440e 100644
--- a/pkgs/applications/system/tango-controls/pogo.nix
+++ b/pkgs/applications/system/tango-controls/pogo.nix
@@ -36,7 +36,7 @@ mavenJdk11.buildMavenPackage rec {
     '';
   };
 
-  mvnHash = "sha256-TspWKitRfbrg6vRd6pmRAkbF0m7PqHSvcrT+wwyLzvg=";
+  mvnHash = "sha256-mN8FfPAGhjJVHGAfd0AYwLuzkE4uaQjE1mr1AKuQapo=";
 
   nativeBuildInputs = [ makeWrapper ];
 
