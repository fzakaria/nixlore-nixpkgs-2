From: "David McKay" <david@rawkode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencv4: 4.3.0 -> 4.5.0
Date: Mon, 26 Oct 2020 10:46:46 +0000
Message-ID: <101749.patch.34b7d6b0171e@nixpkgs.nixlore.dev>
In-Reply-To: <101749@nixpkgs.nixlore.dev>
References: <101749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101749/commits/34b7d6b0171e2a0549f48f8e2c7afb7f196e5eab
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/4.x.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index adeab6b44948..92f70651e1db 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -37,20 +37,20 @@
 assert blas.implementation == "openblas" && lapack.implementation == "openblas";
 
 let
-  version = "4.3.0";
+  version = "4.5.0";
 
   src = fetchFromGitHub {
     owner  = "opencv";
     repo   = "opencv";
     rev    = version;
-    sha256 = "1r9bq9p1x99g2y8jvj9428sgqvljz75dm5vrfsma7hh5wjhz9775";
+    sha256 = "0kv64hinfb07m7rld8b5iy8qkwi465rl1v8pf3fvd2ankmyb1m5w";
   };
 
   contribSrc = fetchFromGitHub {
     owner  = "opencv";
     repo   = "opencv_contrib";
     rev    = version;
-    sha256 = "068b4f95rlryab3mffxs2w6dnbmbhrnpsdgl007rxk4bwnz29y49";
+    sha256 = "1gls9c7r08amgi9hljbpscka6siiqfnmhfzr7qrm29xki882d3v4";
   };
 
   # Contrib must be built in order to enable Tesseract support:
