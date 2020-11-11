From: "JesusMtnez" <jesusmartinez93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.scalameta.metals: 1.9.4 -> 1.9.6
Date: Wed, 11 Nov 2020 11:25:31 +0000
Message-ID: <103433.patch.effe704bd3f9@nixpkgs.nixlore.dev>
In-Reply-To: <103433@nixpkgs.nixlore.dev>
References: <103433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103433/commits/effe704bd3f9371c04b95aa69704f14646742aa0
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 53796981e59c..f2bb31cfeccf 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -191,8 +191,8 @@ stdenv.lib.mapAttrs (_n: stdenv.lib.recurseIntoAttrs)
     mktplcRef = {
       name = "metals";
       publisher = "scalameta";
-      version = "1.9.4";
-      sha256 = "029s1al1f3qk4pa3539rs045g9jwkhbmdg7wj7biqc6shcria4ca";
+      version = "1.9.6";
+      sha256 = "12sjzk64kz7z8zqh3zg1dyb3v4c5xxgi1ain1jvw8hwf0hicqlgi";
     };
     meta = {
       license = stdenv.lib.licenses.asl20;
