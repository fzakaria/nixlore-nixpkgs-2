From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] abc-verifier: 2022.05.06 -> 2022.07.01
Date: Tue, 05 Jul 2022 06:06:53 +0000
Message-ID: <180202.patch.d6178728f81e@nixpkgs.nixlore.dev>
In-Reply-To: <180202@nixpkgs.nixlore.dev>
References: <180202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180202/commits/d6178728f81e7f0f16dc10ba7975819a20ced716
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/abc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/abc/default.nix b/pkgs/applications/science/logic/abc/default.nix
index 11121d1f5584..4f1b5e2ee640 100644
--- a/pkgs/applications/science/logic/abc/default.nix
+++ b/pkgs/applications/science/logic/abc/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   pname   = "abc-verifier";
-  version = "2022.05.06";
+  version = "2022.07.01";
 
   src = fetchFromGitHub {
     owner = "yosyshq";
     repo  = "abc";
-    rev   = "09a7e6dac739133a927ae7064d319068ab927f90";
-    hash  = "sha256-+1UcYjK2mvhlTHl6lVCcj5q+1D8RUTquHaajSl5NuJg=";
+    rev   = "18634305282c81b0f4a08de4ebca6ccc95b11748";
+    hash  = "sha256-GwriIyrayRS+M0wErvIIUWHuh+FwlKpowvBjBgkdy4o=";
   };
 
   nativeBuildInputs = [ cmake ];
