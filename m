From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.napalm: 3.3.1 -> 3.4.0
Date: Mon, 28 Mar 2022 04:48:54 +0000
Message-ID: <166031.patch.c972422bde7c@nixpkgs.nixlore.dev>
In-Reply-To: <166031@nixpkgs.nixlore.dev>
References: <166031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166031/commits/c972422bde7cd8f67b56acdd87ee5c50862dced0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/napalm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/napalm/default.nix b/pkgs/development/python-modules/napalm/default.nix
index 2266283cc53b..104d2270dae9 100644
--- a/pkgs/development/python-modules/napalm/default.nix
+++ b/pkgs/development/python-modules/napalm/default.nix
@@ -4,13 +4,13 @@
 
 buildPythonPackage rec {
   pname = "napalm";
-  version = "3.3.1";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "napalm-automation";
     repo = "napalm";
     rev = version;
-    sha256 = "15h1h1a3avv48i14x96b8v7zkhmwg7dnzxycxr18f9530j237rq6";
+    sha256 = "sha256-pbOuwcr/qDbTfiU4JjUXZqc69DZAIXKNuiZYesMOW4U=";
   };
 
   buildInputs = [ setuptools ];
