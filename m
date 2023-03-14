From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] s2n-tls: 1.3.38 -> 1.3.39
Date: Tue, 14 Mar 2023 06:05:53 +0000
Message-ID: <221117.patch.b0cd9107fc03@nixpkgs.nixlore.dev>
In-Reply-To: <221117@nixpkgs.nixlore.dev>
References: <221117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221117/commits/b0cd9107fc036ff503b9556a28150a88bb4bb127
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aws/s2n-tls/releases/tag/v1.3.39
---
 pkgs/development/libraries/s2n-tls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/s2n-tls/default.nix b/pkgs/development/libraries/s2n-tls/default.nix
index 09bd7c1cac48..3484e98bfbaf 100644
--- a/pkgs/development/libraries/s2n-tls/default.nix
+++ b/pkgs/development/libraries/s2n-tls/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "s2n-tls";
-  version = "1.3.38";
+  version = "1.3.39";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-i4mY6c6YUQvqbH82MGGuHEfsCUDSBQbjtJjeRBkOEf4=";
+    sha256 = "sha256-2vMEzHgwvcjHJZ4eloAWv1ioUXAatGfHT9OEclwKB3A=";
   };
 
   nativeBuildInputs = [ cmake ];
