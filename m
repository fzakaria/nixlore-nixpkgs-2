From: "Chris Marchesi" <chrism@vancluevertech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] input-leap: update to edaa634
Date: Mon, 09 Oct 2023 17:41:38 +0000
Message-ID: <260026.patch.b47e6c56416a@nixpkgs.nixlore.dev>
In-Reply-To: <260026@nixpkgs.nixlore.dev>
References: <260026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260026/commits/b47e6c56416aa64c2bdb596e4d1721fcc1b5b7aa
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/input-leap/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
index 810dd76db68e..1c18e7fd16b2 100644
--- a/pkgs/applications/misc/input-leap/default.nix
+++ b/pkgs/applications/misc/input-leap/default.nix
@@ -26,13 +26,13 @@
 
 mkDerivation rec {
   pname = "input-leap";
-  version = "unstable-2023-05-24";
+  version = "unstable-2023-08-08";
 
   src = fetchFromGitHub {
     owner = "input-leap";
     repo = "input-leap";
-    rev = "5e2f37bf9ec17627ae33558d99f90b7608ace422";
-    hash = "sha256-55RqdRu/Hi2OTiLjAFJ6Gdgg9iO5NIIJCsOkUQjR9hk=";
+    rev = "3e681454b737633a70f2f3b789046a5cb1946708";
+    hash = "sha256-OZMVz075oC7UQI7F9uDz8F6eBr1WN4aYxLFq9bc3M6g=";
     fetchSubmodules = true;
   };
 
