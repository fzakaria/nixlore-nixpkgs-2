From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/pynndescent/default.nix
Date: Sun, 24 Jan 2021 13:07:10 +0000
Message-ID: <110688.patch.3012c1c88442@nixpkgs.nixlore.dev>
In-Reply-To: <110688@nixpkgs.nixlore.dev>
References: <110688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110688/commits/3012c1c8844294c61f3cb68729d6f8c3a5849af3
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/pynndescent/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pynndescent/default.nix b/pkgs/development/python-modules/pynndescent/default.nix
index fd0aa18de14a..aab8f4e743a2 100644
--- a/pkgs/development/python-modules/pynndescent/default.nix
+++ b/pkgs/development/python-modules/pynndescent/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   };
 
   patches = [
-    # fixes tests, included in next version
+    # fixes tests, included in 0.5.2
     (fetchpatch {
       url = "https://github.com/lmcinnes/pynndescent/commit/ef5d8c3c3bfe976063b6621e3e0734c0c22d813b.patch";
       sha256 = "sha256-49n3kevs3wpzd4FfZVKmNpF2o1V8pJs4KOx8zCAhR3s=";
