From: "Andreas Mosti" <andreas.mosti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bumping package version to 1.23.0
Date: Fri, 11 Mar 2022 17:41:58 +0000
Message-ID: <163689.patch.04d57593db9e@nixpkgs.nixlore.dev>
In-Reply-To: <163689@nixpkgs.nixlore.dev>
References: <163689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163689/commits/04d57593db9e53aa991c97326f6f304e96926da4
X-GitHub-Login: andmos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally.
---
 pkgs/applications/misc/dasel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/dasel/default.nix b/pkgs/applications/misc/dasel/default.nix
index 1741e9086695..0e8d62da24a7 100644
--- a/pkgs/applications/misc/dasel/default.nix
+++ b/pkgs/applications/misc/dasel/default.nix
@@ -5,7 +5,7 @@
 
 buildGoModule rec {
   pname = "dasel";
-  version = "1.22.1";
+  version = "1.23.0";
 
   src = fetchFromGitHub {
     owner = "TomWright";
