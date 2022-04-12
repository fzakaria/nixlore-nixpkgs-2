From: "madonius" <info@madoni.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add packages to the top registry
Date: Tue, 12 Apr 2022 21:57:54 +0000
Message-ID: <168414.patch.dff8d43909b4@nixpkgs.nixlore.dev>
In-Reply-To: <168414@nixpkgs.nixlore.dev>
References: <168414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168414/commits/dff8d43909b4147694e4cf141b3f89505e1978a1
X-GitHub-Login: madonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c67d5a6ee91..31f04a5f7235 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3025,7 +3025,9 @@ with pkgs;
 
   bukubrow = callPackage ../tools/networking/bukubrow { };
 
-  burpsuite = callPackage ../tools/networking/burpsuite {};
+  burpsuite = callPackage ../tools/networking/burpsuite/community.nix {};
+
+  burpsuite-pro = callPackage ../tools/networking/burpsuite/professional.nix {};
 
   bs-platform = callPackage ../development/compilers/bs-platform {};
 
