From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsv: 2022-11-12 -> 0.3.3-alpha
Date: Mon, 05 Dec 2022 01:22:23 +0000
Message-ID: <204567.patch.1fe2960f02fd@nixpkgs.nixlore.dev>
In-Reply-To: <204567@nixpkgs.nixlore.dev>
References: <204567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204567/commits/1fe2960f02fd022736c106fa091d01ea99fc0193
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/liquidaty/zsv/releases/tag/v0.3.3-alpha
(cherry picked from commit 4607cb53b4bd796441020baab133e81c9a1b221e)
---
 pkgs/development/tools/zsv/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/zsv/default.nix b/pkgs/development/tools/zsv/default.nix
index 7a02b42f8f8f..a4aabab9d93f 100644
--- a/pkgs/development/tools/zsv/default.nix
+++ b/pkgs/development/tools/zsv/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "zsv";
-  version = "unstable-2022-11-12";
+  version = "0.3.3-alpha";
 
   src = fetchFromGitHub {
     owner = "liquidaty";
     repo = "zsv";
-    rev = "058a990e2086e639d1e11ed8b2ae81b03e4bfcac";
-    sha256 = "sha256-V1wkwNSpMsSpaL/j4z4TN59W1+Xn6MYMEWBdwdtTz+s=";
+    rev = "v${version}";
+    sha256 = "sha256-gKtnyBCgiXNKiAjOYk2rxExfcNGHEAmjealcCTWRj+M=";
   };
 
   nativeBuildInputs = [ perl ];
