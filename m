From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pkce: 1.0.2 -> 1.0.3
Date: Tue, 09 Feb 2021 08:03:03 +0000
Message-ID: <112483.patch.3565e195b09a@nixpkgs.nixlore.dev>
In-Reply-To: <112483@nixpkgs.nixlore.dev>
References: <112483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112483/commits/3565e195b09adab1b09256b3f6ca0dcd56eb2f47
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pkce/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pkce/default.nix b/pkgs/development/python-modules/pkce/default.nix
index 4343899e040c..5dc77a2661ba 100644
--- a/pkgs/development/python-modules/pkce/default.nix
+++ b/pkgs/development/python-modules/pkce/default.nix
@@ -6,13 +6,13 @@
 
 buildPythonPackage rec {
   pname = "pkce";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "RomeoDespres";
     repo = pname;
     rev = version;
-    sha256 = "15fzpp3b5qmj27hpgnwkzjwllgwwdfccizz8ydmliakm2hdr1xpn";
+    sha256 = "sha256-dOHCu0pDXk9LM4Yobaz8GAfVpBd8rXlty+Wfhx+WPME=";
   };
 
   checkInputs = [ pytestCheckHook ];
