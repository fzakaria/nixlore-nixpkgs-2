From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/admin/google-cloud-sdk/default.nix
Date: Thu, 28 Oct 2021 12:48:05 +0000
Message-ID: <143375.patch.4f8999daba5d@nixpkgs.nixlore.dev>
In-Reply-To: <143375@nixpkgs.nixlore.dev>
References: <143375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143375/commits/4f8999daba5dd5f56783d06f9478cde224e7637a
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/admin/google-cloud-sdk/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
index 17be23a88e35..8ab301eeb38c 100644
--- a/pkgs/tools/admin/google-cloud-sdk/default.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/default.nix
@@ -118,7 +118,6 @@ in stdenv.mkDerivation rec {
   '';
 
   doInstallCheck = true;
-  # Minor smoke test, used to be a NixOS test.
   installCheckPhase = ''
     $out/bin/gcloud version --format json | jq '."Google Cloud SDK"' | grep "${version}"
   '';
