From: "Jason Carr" <jcarr250@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lesspass-cli: 9.0.0 -> 9.1.9
Date: Wed, 09 Sep 2020 07:19:25 +0000
Message-ID: <97511.patch.ff99c52704df@nixpkgs.nixlore.dev>
In-Reply-To: <97511@nixpkgs.nixlore.dev>
References: <97511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97511/commits/ff99c52704df296411a61247cc6be13262b7cd6f
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/lesspass-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/lesspass-cli/default.nix b/pkgs/tools/security/lesspass-cli/default.nix
index 0d59c34ee9a3..5bf7358fa76a 100644
--- a/pkgs/tools/security/lesspass-cli/default.nix
+++ b/pkgs/tools/security/lesspass-cli/default.nix
@@ -6,13 +6,13 @@ let
 in
 buildPythonApplication rec {
   pname = "lesspass-cli";
-  version = "9.0.0";
+  version = "9.1.9";
 
   src = fetchFromGitHub {
     owner = repo;
     repo = repo;
     rev = version;
-    sha256 = "1mdv0c0fn4d72iigy8hz4s7kf7q3pg4gjjadxwxyjwsalapnsapk";
+    sha256 = "126zk248s9r72qk9b8j27yvb8gglw49kazwz0sd69b5kkxvhz2dh";
   };
   sourceRoot = "source/cli";
 
