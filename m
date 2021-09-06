From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] arcan.pipeworld: 0.0.0+unstable=2021-05-27 -> 0.0.0+unstable=2021-08-01
Date: Mon, 06 Sep 2021 07:48:18 +0000
Message-ID: <136865.patch.24458c55fc8a@nixpkgs.nixlore.dev>
In-Reply-To: <136865@nixpkgs.nixlore.dev>
References: <136865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136865/commits/24458c55fc8a897eb0745f5e4cfccd41400c31d9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/arcan/pipeworld.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/arcan/pipeworld.nix b/pkgs/desktops/arcan/pipeworld.nix
index a48ce5044ca0..78af4ee049ee 100644
--- a/pkgs/desktops/arcan/pipeworld.nix
+++ b/pkgs/desktops/arcan/pipeworld.nix
@@ -5,13 +5,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pipeworld";
-  version = "0.0.0+unstable=2021-05-27";
+  version = "0.0.0+unstable=2021-08-01";
 
   src = fetchFromGitHub {
     owner = "letoram";
     repo = pname;
-    rev = "c26df9ca0225ce2fd4f89e7ec59d4ab1f94a4c2e";
-    hash = "sha256-RkDAbM1q4o61RGPLPLXHLvbvClp+bfjodlWgUGoODzA=";
+    rev = "311cc91946be63faab3b1578bc1d40668dd30f8c";
+    hash = "sha256-iqcdVzEp4ST/f93+9fGSwvJMj7BznNtoEx4F3oMPCYk=";
   };
 
   installPhase = ''
