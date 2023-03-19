From: "lunik1" <ch.gpg@themaw.xyz>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_iosevka:_20.0.0_=E2=86=92_21.1.0?=
Date: Sun, 19 Mar 2023 14:11:32 +0000
Message-ID: <222023.patch.fae77bd5919e@nixpkgs.nixlore.dev>
In-Reply-To: <222023@nixpkgs.nixlore.dev>
References: <222023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222023/commits/fae77bd5919e670380e5bd1a99dafe8336409c91
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/be5invis/iosevka/compare/v20.0.0...v21.1.0
---
 pkgs/data/fonts/iosevka/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
index d7c0d619105d..7a56d14a8f9f 100644
--- a/pkgs/data/fonts/iosevka/default.nix
+++ b/pkgs/data/fonts/iosevka/default.nix
@@ -55,16 +55,16 @@ assert (extraParameters != null) -> set != null;
 
 buildNpmPackage rec {
   pname = if set != null then "iosevka-${set}" else "iosevka";
-  version = "20.0.0";
+  version = "21.1.0";
 
   src = fetchFromGitHub {
     owner = "be5invis";
     repo = "iosevka";
     rev = "v${version}";
-    hash = "sha256-JXlv9/P5tBAnRVNCBavG5AtM11Q6mikTN+Qu+u3pLP0=";
+    hash = "sha256-BPGobG2J5JZC3JzB8kQtXt9sDwr6aFWFojRByr/DNDU=";
   };
 
-  npmDepsHash = "sha256-fecGkN6MEdBP8UokBY/w0TnPOC93KsAISEg3VW0bvHU=";
+  npmDepsHash = "sha256-WNSyZ/ch75jxzQQvsKVz15XHZrlV4SGrdCX96TnWqN0=";
 
   nativeBuildInputs = [
     remarshal
