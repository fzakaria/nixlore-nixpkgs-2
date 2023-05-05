From: "rogarb" <69053978+rogarb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toot: 0.34.1 -> 0.36.0 (#227688)
Date: Fri, 05 May 2023 19:46:21 +0000
Message-ID: <230178.patch.9fdf1d44c7d9@nixpkgs.nixlore.dev>
In-Reply-To: <230178@nixpkgs.nixlore.dev>
References: <230178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230178/commits/9fdf1d44c7d9b3a5918439b29a3449aba26ad68c
X-GitHub-Login: rogarb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4a5817c44a62c415ce3ec24ff832d12108805012)
---
 pkgs/applications/misc/toot/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/toot/default.nix b/pkgs/applications/misc/toot/default.nix
index 933464b62631..171e7dd56c46 100644
--- a/pkgs/applications/misc/toot/default.nix
+++ b/pkgs/applications/misc/toot/default.nix
@@ -2,13 +2,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "toot";
-  version = "0.28.0";
+  version = "0.36.0";
 
   src = fetchFromGitHub {
     owner  = "ihabunek";
     repo   = "toot";
-    rev    = version;
-    sha256 = "076r6l89gxjwxjpiklidcs8yajn5c2bnqjvbj4wc559iqdqj88lz";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-gEQA9PASSKAMqulOaK8ynBXX7BdptY1uwdS1tOf3/Jc=";
   };
 
   checkInputs = with python3Packages; [ pytest ];
