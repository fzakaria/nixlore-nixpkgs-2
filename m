From: "Laurent CaniBot" <laurent@marigold.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ligo: 0.72.0 -> 0.73.0
Date: Thu, 07 Sep 2023 13:24:05 +0000
Message-ID: <253859.patch.be4af6408a06@nixpkgs.nixlore.dev>
In-Reply-To: <253859@nixpkgs.nixlore.dev>
References: <253859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253859/commits/be4af6408a066e26f7ed3c4e354beaab8edd0c79
X-GitHub-Login: Marigold-infrabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ligo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
index 8257eab56aa2..0bc4a5193807 100644
--- a/pkgs/development/compilers/ligo/default.nix
+++ b/pkgs/development/compilers/ligo/default.nix
@@ -15,12 +15,12 @@
 
 ocamlPackages.buildDunePackage rec {
   pname = "ligo";
-  version = "0.72.0";
+  version = "0.73.0";
   src = fetchFromGitLab {
     owner = "ligolang";
     repo = "ligo";
     rev = version;
-    sha256 = "sha256-DQ3TxxLxi8/W1+uBX7NEBIsVXBKnJBa6YNRBFleNrEA=";
+    sha256 = "sha256-qffyCxgJ7L9u5h3MqNcJ2xlIrmQE03bMuQYH1gzMsHE=";
     fetchSubmodules = true;
   };
 
