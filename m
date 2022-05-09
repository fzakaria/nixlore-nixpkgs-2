From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 99/99] prometheus-cpp: 1.0.0 -> 1.0.1
Date: Mon, 09 May 2022 08:38:13 +0000
Message-ID: <172150.patch.3688d1b4397e@nixpkgs.nixlore.dev>
In-Reply-To: <172150@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150/commits/3688d1b4397e1b25c26bae4368810d533a779d6c
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/prometheus-cpp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/prometheus-cpp/default.nix b/pkgs/development/libraries/prometheus-cpp/default.nix
index 1591f8a332c8..8730b1d7fd7d 100644
--- a/pkgs/development/libraries/prometheus-cpp/default.nix
+++ b/pkgs/development/libraries/prometheus-cpp/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "prometheus-cpp";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "jupp0r";
     repo = pname;
     rev = "v${version}";
-    sha256 = "L6CXRup3kU1lY5UnwPbaOwEtCeAySNmFCPmHwsk6cRE=";
+    sha256 = "F8paJhptEcOMtP0FCJ3ragC4kv7XSVPiZheM5UZChno=";
   };
 
   nativeBuildInputs = [ cmake ];
