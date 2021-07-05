From: "Ilan Joselevich" <56614642+Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] Apply suggestions from code review
Date: Mon, 05 Jul 2021 17:06:24 +0000
Message-ID: <129344.patch.1bf1f42044c0@nixpkgs.nixlore.dev>
In-Reply-To: <129344@nixpkgs.nixlore.dev>
References: <129344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129344/commits/1bf1f42044c01ed6a20a72d582211de94d48880e
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/keyboard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/keyboard/default.nix b/pkgs/development/python-modules/keyboard/default.nix
index 7f1e38464b5d..73016dd3ab2f 100644
--- a/pkgs/development/python-modules/keyboard/default.nix
+++ b/pkgs/development/python-modules/keyboard/default.nix
@@ -5,8 +5,8 @@ python3Packages.buildPythonPackage rec {
   version = "0.13.5";
 
   src = fetchFromGitHub {
-    owner = "boppreh"; 
-    repo = "${pname}";
+    owner = "boppreh";
+    repo = pname;
     rev = "v${version}";
     sha256 = "sha256-U4GWhPp28azBE3Jn9xpLxudOKx0PjnYO77EM2HsJ9lM=";
   };
