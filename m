From: "veleth" <llathasa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] profetch: indentation fix
Date: Thu, 12 Aug 2021 11:36:21 +0000
Message-ID: <133616.patch.b2a1e0bd7fa4@nixpkgs.nixlore.dev>
In-Reply-To: <133616@nixpkgs.nixlore.dev>
References: <133616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133616/commits/b2a1e0bd7fa4583830cfd5122728c023341fa41b
X-GitHub-Login: q60
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/profetch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/profetch/default.nix b/pkgs/tools/misc/profetch/default.nix
index 11684579f187..3ed264c38de3 100644
--- a/pkgs/tools/misc/profetch/default.nix
+++ b/pkgs/tools/misc/profetch/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
       runHook preInstall
       install -Dm755 -t $out/bin profetch
-    runHook postInstall
+      runHook postInstall
   '';
 
   meta = with lib; {
