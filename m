From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/tools/admin/google-cloud-sdk/default.nix
Date: Thu, 28 Oct 2021 12:48:04 +0000
Message-ID: <143375.patch.b9cb71c48ba8@nixpkgs.nixlore.dev>
In-Reply-To: <143375@nixpkgs.nixlore.dev>
References: <143375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143375/commits/b9cb71c48ba8b99c66040de1f9c961d6ada829ec
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/google-cloud-sdk/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
index 3ab4ff5c8799..17be23a88e35 100644
--- a/pkgs/tools/admin/google-cloud-sdk/default.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/default.nix
@@ -117,7 +117,6 @@ in stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-
   doInstallCheck = true;
   # Minor smoke test, used to be a NixOS test.
   installCheckPhase = ''
