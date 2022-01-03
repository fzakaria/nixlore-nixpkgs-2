From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/42] bicgl.src: fix sha
Date: Mon, 03 Jan 2022 20:17:00 +0000
Message-ID: <153386.patch.f77a83b27913@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386/commits/f77a83b27913fd48cb20af5167c07d18fbca2ea5
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/biology/bicgl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/biology/bicgl/default.nix b/pkgs/development/libraries/science/biology/bicgl/default.nix
index 4f98874b2595..9006f1d3f84b 100644
--- a/pkgs/development/libraries/science/biology/bicgl/default.nix
+++ b/pkgs/development/libraries/science/biology/bicgl/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     inherit owner;
     repo = pname;
     rev = "61a035751c9244fcca1edf94d6566fa2a709ce90";
-    sha256 = "0lzirdi1mf4yl8srq7vjn746sbydz7h0wjh7wy8gycy6hq04qrg4";
+    sha256 = "sha256-5ShNbjfAt9FDkXZHRj2T7qI/Kx+0AnoDHXDoO9kVdbI=";
   };
 
   nativeBuildInputs = [ cmake ];
