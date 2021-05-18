From: "Jichao Ouyang" <oyanglulu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] synology-drive-client: rm whitespace
Date: Tue, 18 May 2021 10:56:50 +0000
Message-ID: <123493.patch.d96cbea14554@nixpkgs.nixlore.dev>
In-Reply-To: <123493@nixpkgs.nixlore.dev>
References: <123493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123493/commits/d96cbea14554f79d2ab00786e7fa44f4717c7a41
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/synology-drive-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/synology-drive-client/default.nix b/pkgs/applications/networking/synology-drive-client/default.nix
index bdd9ddfa87d1..0e06ebe47ed0 100644
--- a/pkgs/applications/networking/synology-drive-client/default.nix
+++ b/pkgs/applications/networking/synology-drive-client/default.nix
@@ -21,7 +21,7 @@ let
   versionNumber = "2.0.4";
 in stdenv.mkDerivation {
   pname = "synology-drive-client";
-  
+
   version = versionNumber;
 
   srcs = [
