From: "Wojciech Nawrocki" <wjnawrocki@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] drat-trim: 2020-06-05 -> 2023-05-22
Date: Mon, 11 Sep 2023 03:22:26 +0000
Message-ID: <254490.patch.cf7bdf94863f@nixpkgs.nixlore.dev>
In-Reply-To: <254490@nixpkgs.nixlore.dev>
References: <254490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254490/commits/cf7bdf94863f5feabb0b76afd824fe9f74353d71
X-GitHub-Login: Vtec234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/drat-trim/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/logic/drat-trim/default.nix b/pkgs/applications/science/logic/drat-trim/default.nix
index c58a29dc2894..8fb64d371ae2 100644
--- a/pkgs/applications/science/logic/drat-trim/default.nix
+++ b/pkgs/applications/science/logic/drat-trim/default.nix
@@ -1,14 +1,14 @@
 { lib, stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation {
-  pname = "drat-trim-unstable";
-  version = "2020-06-05";
+  pname = "drat-trim";
+  version = "2023-05-22";
 
   src = fetchFromGitHub {
     owner = "marijnheule";
     repo = "drat-trim";
-    rev = "9afad0f7156a1e9c6ce19dce5d72cf1cb9a3ef27";
-    sha256 = "1zq585igfaknwqbvv2cji744016zxadbvr0ifr5l6yq13m0vvn3b";
+    rev = "2e5e29cb0019d5cfd547d4208dca1b3ec290349f";
+    hash = "sha256-sV3A0f1TLSaTIdAtT6y8rU3ZS2UqEePJYSf3UySOlSA=";
   };
 
   postPatch = ''
