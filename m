From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbc: 2.10.4 -> 2.10.5
Date: Thu, 11 Mar 2021 07:23:31 +0000
Message-ID: <115901.patch.4e760fb7d32e@nixpkgs.nixlore.dev>
In-Reply-To: <115901@nixpkgs.nixlore.dev>
References: <115901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115901/commits/4e760fb7d32e9510799954a8e209220a35bd3aec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/cbc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/cbc/default.nix b/pkgs/applications/science/math/cbc/default.nix
index 1909e4bb1d04..15b5b117c4cb 100644
--- a/pkgs/applications/science/math/cbc/default.nix
+++ b/pkgs/applications/science/math/cbc/default.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation rec {
   pname = "cbc";
-  version = "2.10.4";
+  version = "2.10.5";
 
   # Note: Cbc 2.10.5 contains Clp 1.17.5 which hits this bug
   # that breaks or-tools https://github.com/coin-or/Clp/issues/130
 
   src = fetchurl {
     url = "https://www.coin-or.org/download/source/Cbc/Cbc-${version}.tgz";
-    sha256 = "0zq66j1vvpslswhzi9yfgkv6vmg7yry4pdmfgqaqw2vhyqxnsy39";
+    sha256 = "sha256-2hqUVkhnmyG6VrRUuB6TlFHceVHZvrPD4U8Y9k3eaXI=";
   };
 
   # or-tools has a hard dependency on Cbc static libraries, so we build both
