From: "Damien Biasotto" <damien.biasotto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Removed unused input
Date: Fri, 24 Mar 2023 20:43:18 +0000
Message-ID: <222947.patch.32f09c8487ba@nixpkgs.nixlore.dev>
In-Reply-To: <222947@nixpkgs.nixlore.dev>
References: <222947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222947/commits/32f09c8487babc859391d30584bf634ffb2f8d18
X-GitHub-Login: lewalkingdad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jetbrains-jdk/jcef.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
index 041bd8eec4e8..47250e0d98af 100644
--- a/pkgs/development/compilers/jetbrains-jdk/jcef.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
@@ -11,7 +11,6 @@
 , lib
 , ant
 , ninja
-, clang
 , debugBuild ? false
 
 , glib
