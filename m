From: "rogarb" <rogarb@rgarbage.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] toot: 0.34.1 -> 0.36.0
Date: Sat, 22 Apr 2023 21:13:08 +0000
Message-ID: <227688.patch.67406ad62cda@nixpkgs.nixlore.dev>
In-Reply-To: <227688@nixpkgs.nixlore.dev>
References: <227688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227688/commits/67406ad62cdadf00bfe76122edc9d54181b6ca53
X-GitHub-Login: rogarb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ihabunek/toot/releases/tag/0.36.0
---
 pkgs/applications/misc/toot/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/toot/default.nix b/pkgs/applications/misc/toot/default.nix
index 6edae3b2eed7..7543cc20c914 100644
--- a/pkgs/applications/misc/toot/default.nix
+++ b/pkgs/applications/misc/toot/default.nix
@@ -2,16 +2,16 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "toot";
-  version = "0.34.1";
+  version = "0.36.0";
 
   src = fetchFromGitHub {
     owner  = "ihabunek";
     repo   = "toot";
     rev = "refs/tags/${version}";
-    sha256 = "sha256-5LTd3FPodYxMm4zZJsAfO0O1Y0AXUxaz+ZtEh6b5Etw=";
+    sha256 = "sha256-gEQA9PASSKAMqulOaK8ynBXX7BdptY1uwdS1tOf3/Jc=";
   };
 
-  nativeCheckInputs = with python3Packages; [ pytest ];
+  checkInputs = with python3Packages; [ pytest ];
 
   propagatedBuildInputs = with python3Packages;
     [ requests beautifulsoup4 future wcwidth urwid psycopg2 ];
