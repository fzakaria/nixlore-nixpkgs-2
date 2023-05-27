From: "Timon Stampfli" <timon@timon.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtools: 2.095.1 -> 2.103.1
Date: Sat, 27 May 2023 12:22:28 +0000
Message-ID: <234422.patch.9751fb4c9a97@nixpkgs.nixlore.dev>
In-Reply-To: <234422@nixpkgs.nixlore.dev>
References: <234422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234422/commits/9751fb4c9a974203a9ecc9ea35c22d188c298f42
X-GitHub-Login: stammon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes the broken Hydra build.

For ZHF #230712 at the #ZurichZHF hackathon!
---
 pkgs/development/tools/dtools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/dtools/default.nix b/pkgs/development/tools/dtools/default.nix
index f1d841828b3f..d605e4d4ef40 100644
--- a/pkgs/development/tools/dtools/default.nix
+++ b/pkgs/development/tools/dtools/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "dtools";
-  version = "2.095.1";
+  version = "2.103.1";
 
   src = fetchFromGitHub {
     owner = "dlang";
     repo = "tools";
     rev = "v${version}";
-    sha256 = "sha256:0rdfk3mh3fjrb0h8pr8skwlq6ac9hdl1fkrkdl7n1fa2806b740b";
+    sha256 = "sha256-XM4gUxcarQCOBR8W/o0iWAI54PyLDkH6CsDce22Cnu4=";
     name = "dtools";
   };
 
