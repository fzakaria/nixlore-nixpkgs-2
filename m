From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/top-level/all-packages.nix
Date: Wed, 31 Mar 2021 03:13:41 +0000
Message-ID: <118120.patch.cfd779a86c97@nixpkgs.nixlore.dev>
In-Reply-To: <118120@nixpkgs.nixlore.dev>
References: <118120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118120/commits/cfd779a86c979931ab70482b94a8cb64091460b4
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee08a9e23975..c21d9efd7dd0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10408,7 +10408,6 @@ in
 
   gleam = callPackage ../development/compilers/gleam {
     inherit (darwin.apple_sdk.frameworks) Security;
-    inherit (darwin) libiconv;
   };
 
   gtk-server = callPackage ../development/interpreters/gtk-server {};
