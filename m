From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] organicmaps: 2021-06-07 -> 2021.07.08-3
Date: Sun, 16 May 2021 16:42:46 +0000
Message-ID: <123259.patch.15607becd17e@nixpkgs.nixlore.dev>
In-Reply-To: <123259@nixpkgs.nixlore.dev>
References: <123259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123259/commits/15607becd17e6c0b2405bff31d959ee7b99d9fdd
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/organicmaps/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
index e88ac90b39b1..1607f6bfda7f 100644
--- a/pkgs/applications/misc/organicmaps/default.nix
+++ b/pkgs/applications/misc/organicmaps/default.nix
@@ -17,13 +17,13 @@
 
 mkDerivation rec {
   pname = "organicmaps";
-  version = "2021-06-07";
+  version = "2021.07.08-3";
 
   src = fetchFromGitHub {
     owner = "organicmaps";
     repo = "organicmaps";
     rev = version;
-    sha256 = "sha256-K/jR7wd0zgN3BHFRvAT8TfNtYi8Ph7yHArRL23ksACM=";
+    sha256 = "sha256-R53q+g7WZ//Wk5EGVZn1pyCU+C/DunhDKOIo8k37gdE=";
     fetchSubmodules = true;
   };
 
