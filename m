From: "thenbe" <33713262+thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brotab: add missing dependency `setuptools`
Date: Fri, 08 Sep 2023 07:14:06 +0000
Message-ID: <253974.patch.6d208146f8b4@nixpkgs.nixlore.dev>
In-Reply-To: <253974@nixpkgs.nixlore.dev>
References: <253974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253974/commits/6d208146f8b4ed6ca7f2793a6e729147a2e62897
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/brotab/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/brotab/default.nix b/pkgs/tools/misc/brotab/default.nix
index ce2effb25ce7..9a58c83ae303 100644
--- a/pkgs/tools/misc/brotab/default.nix
+++ b/pkgs/tools/misc/brotab/default.nix
@@ -25,6 +25,7 @@ python.pkgs.buildPythonApplication rec {
     flask
     psutil
     requests
+    setuptools
   ];
 
   postPatch = ''
