From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Fixed more "Ugly" code
Date: Fri, 01 Sep 2023 13:48:57 +0000
Message-ID: <252781.patch.320c62e840c4@nixpkgs.nixlore.dev>
In-Reply-To: <252781@nixpkgs.nixlore.dev>
References: <252781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252781/commits/320c62e840c4bd59a9d98e16c8e02a99a96c0909
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/emilua/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index b20ef1c091f6b..246613c509a2b 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -27,8 +27,7 @@ let
       repo = "boost.http";
       rev = "93ae527c89ffc517862e1f5f54c8a257278f1195";
       name = "emilua-http";
-      sha256 = "MN29YwkTi0TJ2V+vRI9nUIxvJKsG+j3nT3o0yQB3p0o=";
-      fetchSubmodules = false;
+      hash = "sha256-MN29YwkTi0TJ2V+vRI9nUIxvJKsG+j3nT3o0yQB3p0o=";
   };
 
   trial-protocol-wrap = fetchFromGitHub {
@@ -36,8 +35,7 @@ let
       repo = "trial.protocol";
       rev = "79149f604a49b8dfec57857ca28aaf508069b669";
       name = "trial-protocol";
-      sha256 = "Xd8bX3z9PZWU17N9R95HXdj6qo9at5FBL/+PTVaJgkw=";
-      fetchSubmodules = false;
+      hash = "sha256-Xd8bX3z9PZWU17N9R95HXdj6qo9at5FBL/+PTVaJgkw=";
   };
 in
 stdenv.mkDerivation rec {
@@ -49,8 +47,7 @@ stdenv.mkDerivation rec {
       repo = "emilua";
       rev = "v${version}";
       name = pname;
-      sha256 = "vZITPQ1qUHhw24c0HKdR6VenviOc6JizQQ8w7K94irc=";
-      fetchSubmodules = false;
+      hash = "sha256-vZITPQ1qUHhw24c0HKdR6VenviOc6JizQQ8w7K94irc=";
   };
 
   buildInputs = [
