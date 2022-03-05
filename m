From: "Classix" <43107913+marcleonschulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update of berry from version 1.9 to 1.10
Date: Sat, 05 Mar 2022 21:21:20 +0000
Message-ID: <162928.patch.6f1b558dff47@nixpkgs.nixlore.dev>
In-Reply-To: <162928@nixpkgs.nixlore.dev>
References: <162928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162928/commits/6f1b558dff4782d04994785e066fc320a7424ab4
X-GitHub-Login: Tyrell04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/berry/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/berry/default.nix b/pkgs/applications/window-managers/berry/default.nix
index e7cc1a477c57..29d3d8c5c6ab 100644
--- a/pkgs/applications/window-managers/berry/default.nix
+++ b/pkgs/applications/window-managers/berry/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation rec {
   pname = "berry";
-  version = "0.1.9";
+  version = "0.1.10";
 
   src = fetchFromGitHub {
     owner = "JLErvin";
