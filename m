From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] edk2: add raitobezarius as a maintainer
Date: Sun, 16 Apr 2023 14:47:49 +0000
Message-ID: <226485.patch.8bc95b53ba3d@nixpkgs.nixlore.dev>
In-Reply-To: <226485@nixpkgs.nixlore.dev>
References: <226485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226485/commits/8bc95b53ba3d4fd81e48683e22a20e7f46b0afe9
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/edk2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
index a261e34e22fc..0903d2880ee9 100644
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -86,6 +86,7 @@ edk2 = buildStdenv.mkDerivation {
     homepage = "https://github.com/tianocore/tianocore.github.io/wiki/EDK-II/";
     license = licenses.bsd2;
     platforms = with platforms; aarch64 ++ arm ++ i686 ++ x86_64;
+    maintainers = [ maintainers.raitobezarius ];
   };
 
   passthru = {
