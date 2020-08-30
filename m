From: "Robert Pearce" <me@robertwpearce.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bashcards: 0.1.2 -> 0.1.3
Date: Sun, 30 Aug 2020 15:26:09 +0000
Message-ID: <96682.patch.23ce8c03d8a0@nixpkgs.nixlore.dev>
In-Reply-To: <96682@nixpkgs.nixlore.dev>
References: <96682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96682/commits/23ce8c03d8a08915ac414dfa328efc6824a22896
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provides fixes for a number of shellcheck warnings/errors.
---
 pkgs/tools/misc/bashcards/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/bashcards/default.nix b/pkgs/tools/misc/bashcards/default.nix
index ecaabb43c143..3e91b9741c63 100644
--- a/pkgs/tools/misc/bashcards/default.nix
+++ b/pkgs/tools/misc/bashcards/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   pname = "bashcards";
-  version = "0.1.2";
+  version = "0.1.3";
 
   src = fetchFromGitHub {
     owner = "rpearce";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1zbijbcm9lrqwiax37li0jjqcaxf469wh5d423frain56z1qknxl";
+    sha256 = "1rpqrh0022sbrjvd55a0jvpdqhhka5msf8dsz6adbbmxy3xzgdid";
   };
 
   dontBuild = true;
