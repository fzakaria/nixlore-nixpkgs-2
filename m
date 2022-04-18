From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.authheaders: 0.14.1 -> 0.15.0
Date: Mon, 18 Apr 2022 06:30:23 +0000
Message-ID: <169166.patch.2eea614f58db@nixpkgs.nixlore.dev>
In-Reply-To: <169166@nixpkgs.nixlore.dev>
References: <169166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169166/commits/2eea614f58dbf0c46717d75272ad963051ba6cc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/authheaders/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/authheaders/default.nix b/pkgs/development/python-modules/authheaders/default.nix
index 8593f7f4d742..d240735d0a71 100644
--- a/pkgs/development/python-modules/authheaders/default.nix
+++ b/pkgs/development/python-modules/authheaders/default.nix
@@ -4,11 +4,11 @@
 
 buildPythonPackage rec {
   pname = "authheaders";
-  version = "0.14.1";
+  version = "0.15.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "4e601b5b54080019a2f548fadf80ddf9c5538615607c7fb602936404aafe67e2";
+    sha256 = "sha256-6SbMgs4iob45MoVmGJM+r1+g79sP1VS6FZGlBnHgusw=";
   };
 
   propagatedBuildInputs = [ authres dnspython dkimpy publicsuffix2 ]
