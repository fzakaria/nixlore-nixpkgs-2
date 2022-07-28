From: "ilkecan" <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cheat: 4.2.3 -> 4.2.5
Date: Thu, 28 Jul 2022 17:36:34 +0000
Message-ID: <183406.patch.47c75b2110fa@nixpkgs.nixlore.dev>
In-Reply-To: <183406@nixpkgs.nixlore.dev>
References: <183406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183406/commits/47c75b2110faf234f28e35406cc0e9ab2d762f48
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cheat/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/cheat/default.nix b/pkgs/applications/misc/cheat/default.nix
index bda779dd54f3..a30d671f296b 100644
--- a/pkgs/applications/misc/cheat/default.nix
+++ b/pkgs/applications/misc/cheat/default.nix
@@ -3,13 +3,13 @@
 
 buildGoModule rec {
   pname = "cheat";
-  version = "4.2.3";
+  version = "4.2.5";
 
   src = fetchFromGitHub {
     owner = "cheat";
     repo = "cheat";
-    rev = version;
-    sha256 = "sha256-F0p309rY0PeeOU1K9Had6qI6DCHgzauuuTjMfWoZYBQ=";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-WCNjQ5bfC7xjBt74y//KkMQFFxuP293MAADpp5MxtSA=";
   };
 
   subPackages = [ "cmd/cheat" ];
