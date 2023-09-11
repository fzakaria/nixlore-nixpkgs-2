From: "Wojciech Nawrocki" <wjnawrocki@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drat-trim: 2020-06-05 -> 2023-05-22
Date: Mon, 11 Sep 2023 03:07:26 +0000
Message-ID: <254486.patch.e13fccc891d1@nixpkgs.nixlore.dev>
In-Reply-To: <254486@nixpkgs.nixlore.dev>
References: <254486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254486/commits/e13fccc891d1c820ca7878bee44bc26b240e4e75
X-GitHub-Login: Vtec234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/drat-trim/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/drat-trim/default.nix b/pkgs/applications/science/logic/drat-trim/default.nix
index c58a29dc2894..f0df9a76baba 100644
--- a/pkgs/applications/science/logic/drat-trim/default.nix
+++ b/pkgs/applications/science/logic/drat-trim/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation {
   pname = "drat-trim-unstable";
-  version = "2020-06-05";
+  version = "2023-05-22";
 
   src = fetchFromGitHub {
     owner = "marijnheule";
     repo = "drat-trim";
-    rev = "9afad0f7156a1e9c6ce19dce5d72cf1cb9a3ef27";
-    sha256 = "1zq585igfaknwqbvv2cji744016zxadbvr0ifr5l6yq13m0vvn3b";
+    rev = "2e5e29cb0019d5cfd547d4208dca1b3ec290349f";
+    sha256 = "sha256-sV3A0f1TLSaTIdAtT6y8rU3ZS2UqEePJYSf3UySOlSA=";
   };
 
   postPatch = ''
