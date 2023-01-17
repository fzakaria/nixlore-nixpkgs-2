From: "Chris Aumann" <me@chr4.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update git version to 2.39.1
Date: Tue, 17 Jan 2023 23:30:36 +0000
Message-ID: <211296.patch.174aeeac9009@nixpkgs.nixlore.dev>
In-Reply-To: <211296@nixpkgs.nixlore.dev>
References: <211296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211296/commits/174aeeac90094fa672e500d3bef8732ce0fd0da5
X-GitHub-Login: chr4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 2.39.1 fixes critical security issues CVE-2022-41903 and CVE-2022-23521.
---
 pkgs/applications/version-management/git/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 56f7e697ec87..5c4e9e31d1f0 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -28,7 +28,7 @@ assert sendEmailSupport -> perlSupport;
 assert svnSupport -> perlSupport;
 
 let
-  version = "2.39.0";
+  version = "2.39.1";
   svn = subversionClient.override { perlBindings = perlSupport; };
   gitwebPerlLibs = with perlPackages; [ CGI HTMLParser CGIFast FCGI FCGIProcManager HTMLTagCloud ];
 in
