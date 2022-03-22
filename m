From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] autoadb: fix version number
Date: Tue, 22 Mar 2022 09:27:03 +0000
Message-ID: <165244.patch.65610c7da4ae@nixpkgs.nixlore.dev>
In-Reply-To: <165244@nixpkgs.nixlore.dev>
References: <165244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165244/commits/65610c7da4ae050bc16ebd84e8ccf8820291464f
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/autoadb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/autoadb/default.nix b/pkgs/misc/autoadb/default.nix
index d9c5e6349482..a377796506ea 100644
--- a/pkgs/misc/autoadb/default.nix
+++ b/pkgs/misc/autoadb/default.nix
@@ -2,7 +2,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "autoadb";
-  version = "20200601";
+  version = "unstable-2020-06-01";
 
   src = fetchFromGitHub {
     owner = "rom1v";
