From: "Alex Wied" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tl-expected: 2023-02-15 -> 1.1.0
Date: Mon, 01 May 2023 23:02:39 +0000
Message-ID: <229379.patch.91c65c938b91@nixpkgs.nixlore.dev>
In-Reply-To: <229379@nixpkgs.nixlore.dev>
References: <229379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229379/commits/91c65c938b91c943e92835b0c06a941fc5a46a32
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tl-expected/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/tl-expected/default.nix b/pkgs/development/libraries/tl-expected/default.nix
index 79af37f58e6f..68550b5ab474 100644
--- a/pkgs/development/libraries/tl-expected/default.nix
+++ b/pkgs/development/libraries/tl-expected/default.nix
@@ -1,15 +1,14 @@
 { lib, stdenv, fetchFromGitHub, cmake }:
 
 stdenv.mkDerivation rec {
-  pname = "tl-expected-unstable";
-  version = "2023-02-15"; # 37 commits ahead of version 1.0.0
+  pname = "tl-expected";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "TartanLlama";
     repo = "expected";
-    rev = "9d812f5e3b5bc68023f6e31d29489cdcaacef606";
-    fetchSubmodules = true;
-    hash = "sha256-ZokcGQgHH37nmTMLmxFcun4S1RjXuXb9NfWHet8Fbc4=";
+    rev = "v${version}";
+    hash = "sha256-AuRU8VI5l7Th9fJ5jIc/6mPm0Vqbbt6rY8QCCNDOU50=";
   };
 
   nativeBuildInputs = [ cmake ];
