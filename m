From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinnwand: 1.2.1 -> 1.2.2
Date: Sat, 29 Aug 2020 10:27:29 +0000
Message-ID: <96595.patch.9233ae96924c@nixpkgs.nixlore.dev>
In-Reply-To: <96595@nixpkgs.nixlore.dev>
References: <96595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96595/commits/9233ae96924c7a6dee2d272f067e554b5a4b1acb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some longer standing bugs get squatted in pragmatic ways.
 - Ensure minimum body width to prevent button falling off
   (supakeen/pinnwand#79)
 - Select initial lexer for additional files (supakeen/pinnwand#97)
---
 pkgs/servers/pinnwand/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/pinnwand/default.nix b/pkgs/servers/pinnwand/default.nix
index 360e39ab685d..a2f417d88fae 100644
--- a/pkgs/servers/pinnwand/default.nix
+++ b/pkgs/servers/pinnwand/default.nix
@@ -14,14 +14,14 @@ let
   };
 in with python.pkgs; buildPythonApplication rec {
   pname = "pinnwand";
-  version = "1.2.1";
+  version = "1.2.2";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "supakeen";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1rk7rpyb4vmqxqqv8k9jpjmgakr3mn1iaqxyj34r74p1n5vfzimq";
+    sha256 = "0cxdpc3lxgzakzgvdyyrn234380dm05svnwr8av5nrjp4nm9s8z4";
   };
 
   nativeBuildInputs = [
