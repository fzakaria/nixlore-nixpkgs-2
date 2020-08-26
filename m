From: "vasile luta" <elsile69@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atlassian-jira: 8.10.0 -> 8.11.1
Date: Wed, 26 Aug 2020 11:39:39 +0000
Message-ID: <96362.patch.52703c746b13@nixpkgs.nixlore.dev>
In-Reply-To: <96362@nixpkgs.nixlore.dev>
References: <96362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96362/commits/52703c746b133366a9fd9a6800d3bba0735d12ba
X-GitHub-Login: basilgood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/atlassian/jira.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/atlassian/jira.nix b/pkgs/servers/atlassian/jira.nix
index 81bb6a0e5d2e..5a8952ec5f5b 100644
--- a/pkgs/servers/atlassian/jira.nix
+++ b/pkgs/servers/atlassian/jira.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "atlassian-jira";
-  version = "8.10.0";
+  version = "8.11.1";
 
   src = fetchurl {
     url = "https://product-downloads.atlassian.com/software/jira/downloads/atlassian-jira-software-${version}.tar.gz";
-    sha256 = "1l0kxh4cwqyciylbccd4vfmsvq9cr5sfd0v2gbs3lz41av79mlwa";
+    sha256 = "e73ddf61f15738d70271c50e17bb7206c8ccbca2b265ee2d59aaa8554ee4a85b";
   };
 
   buildPhase = ''
