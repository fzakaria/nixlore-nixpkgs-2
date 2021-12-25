From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlkit: 4.5.9 -> 4.5.14
Date: Sat, 25 Dec 2021 18:19:55 +0000
Message-ID: <152123.patch.9b3ef663b518@nixpkgs.nixlore.dev>
In-Reply-To: <152123@nixpkgs.nixlore.dev>
References: <152123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152123/commits/9b3ef663b51835d37ac8756fe7cd5f07b3898f09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mlkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/mlkit/default.nix b/pkgs/development/compilers/mlkit/default.nix
index 04e9e8a1630e..78f2ae8a074f 100644
--- a/pkgs/development/compilers/mlkit/default.nix
+++ b/pkgs/development/compilers/mlkit/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mlkit";
-  version = "4.5.9";
+  version = "4.5.14";
 
   src = fetchFromGitHub {
     owner = "melsman";
     repo = "mlkit";
     rev = "v${version}";
-    sha256 = "sha256-b+iPuGB82a0r0zl49+RbalxR6OpFNXOxZgubzKE+2M4=";
+    sha256 = "sha256-cFofn34WnNOcgqFtWHApORUH6hMcHe9ZgCdW6LV/15s=";
   };
 
   nativeBuildInputs = [ autoreconfHook mlton ];
