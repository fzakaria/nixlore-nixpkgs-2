From: "Bas Alberts" <13686387+anticomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update pkgs/development/tools/analysis/codeql/default.nix
Date: Thu, 14 Apr 2022 01:29:59 +0000
Message-ID: <168571.patch.b42e83f8b299@nixpkgs.nixlore.dev>
In-Reply-To: <168571@nixpkgs.nixlore.dev>
References: <168571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168571/commits/b42e83f8b299ad37be2d303267ceb3fcc437d6f9
X-GitHub-Login: anticomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Drew <drewrisinger@users.noreply.github.com>
---
 pkgs/development/tools/analysis/codeql/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
index 8b4ae3a2eed5..565c480436e2 100644
--- a/pkgs/development/tools/analysis/codeql/default.nix
+++ b/pkgs/development/tools/analysis/codeql/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   };
 
   # needed until codeql/csharp/tools/linux64/libcoreclrtraceptprovider.so updates its liblttng-ust dependency from liblttng-ust.so.0 to liblttng-ust.so.1
-  autoPatchelfIgnoreMissingDeps=true;
+  autoPatchelfIgnoreMissingDeps = true;
 
   nativeBuildInputs = [
     zlib
