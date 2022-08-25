From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Apply suggestions from code review
Date: Thu, 25 Aug 2022 09:03:36 +0000
Message-ID: <188274.patch.675c8240978f@nixpkgs.nixlore.dev>
In-Reply-To: <188274@nixpkgs.nixlore.dev>
References: <188274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188274/commits/675c8240978fa71af5ffcfb0c5a002620b67bf13
X-GitHub-Login: firefly-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/machine-learning/uarmsolver/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/machine-learning/uarmsolver/default.nix b/pkgs/applications/science/machine-learning/uarmsolver/default.nix
index 78db435a0a90..103dba08b3fd 100644
--- a/pkgs/applications/science/machine-learning/uarmsolver/default.nix
+++ b/pkgs/applications/science/machine-learning/uarmsolver/default.nix
@@ -1,10 +1,10 @@
 { lib
-, stdenv
+, gccStdenv
 , fetchFromGitHub
 , cmake
 }:
 
-stdenv.mkDerivation rec {
+gccStdenv.mkDerivation rec {
   pname = "uarmsolver";
   version = "0.2.4";
 
