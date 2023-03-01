From: "j.r" <j.r@jugendhacker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fdroidserver: 2.1.1 -> 2.2.0
Date: Wed, 01 Mar 2023 12:49:42 +0000
Message-ID: <218985.patch.865618bdc17e@nixpkgs.nixlore.dev>
In-Reply-To: <218985@nixpkgs.nixlore.dev>
References: <218985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218985/commits/865618bdc17e5b9db4b96c5d602aa79fd4c4bfea
X-GitHub-Login: jugendhacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/fdroid/fdroidserver/-/blob/master/CHANGELOG.md#220-2023-02-20
---
 pkgs/development/tools/fdroidserver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
index fd15f24e5390..3b214e853fe6 100644
--- a/pkgs/development/tools/fdroidserver/default.nix
+++ b/pkgs/development/tools/fdroidserver/default.nix
@@ -6,13 +6,13 @@
 
 python.pkgs.buildPythonApplication rec {
   pname = "fdroidserver";
-  version = "2.1.1";
+  version = "2.2.0";
 
   src = fetchFromGitLab {
     owner = "fdroid";
     repo = "fdroidserver";
     rev = version;
-    sha256 = "0qg4vxjcgm05dqk3kyj8lry9wh5bxy0qwz70fiyxb5bi1kwai9ss";
+    sha256 = "16q2bamm2jkdp2zd6iv2gjrk9fcg15vi9w6hfw8ckrnlfaa3z3l2";
   };
 
   postPatch = ''
