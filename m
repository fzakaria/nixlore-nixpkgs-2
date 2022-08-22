From: "Waylon Walker" <quadmx08@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update to latest Gitui version
Date: Mon, 22 Aug 2022 14:20:47 +0000
Message-ID: <187886.patch.742faf16ec61@nixpkgs.nixlore.dev>
In-Reply-To: <187886@nixpkgs.nixlore.dev>
References: <187886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187886/commits/742faf16ec61cb72f43c53bd6ae1e4ecd0bad7ab
X-GitHub-Login: WaylonWalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gitui==0.21.0 just released.  https://github.com/extrawurst/gitui/releases
---
 .../version-management/git-and-tools/gitui/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/gitui/default.nix b/pkgs/applications/version-management/git-and-tools/gitui/default.nix
index e5058ad48e6c..d0a5fedffd2c 100644
--- a/pkgs/applications/version-management/git-and-tools/gitui/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/gitui/default.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "gitui";
-  version = "0.20.1";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "extrawurst";
