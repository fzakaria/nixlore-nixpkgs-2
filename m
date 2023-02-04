From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocfft: fix propagatedBuildInputs typo
Date: Sat, 04 Feb 2023 21:13:17 +0000
Message-ID: <214606.patch.9cb1ca6d71c2@nixpkgs.nixlore.dev>
In-Reply-To: <214606@nixpkgs.nixlore.dev>
References: <214606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214606/commits/9cb1ca6d71c2e3a04660509349556cbc78bfcd93
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

propagatedBuildInputs has been incorrectly spelled for a while now.
---
 pkgs/development/libraries/rocfft/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/rocfft/default.nix b/pkgs/development/libraries/rocfft/default.nix
index 6e5795cd3043..cff991fe8aa1 100644
--- a/pkgs/development/libraries/rocfft/default.nix
+++ b/pkgs/development/libraries/rocfft/default.nix
@@ -58,7 +58,7 @@ let
       openmp
     ];
 
-    propogatedBuildInputs = lib.optionals buildTests [
+    propagatedBuildInputs = lib.optionals buildTests [
       fftw
       fftwFloat
     ];
