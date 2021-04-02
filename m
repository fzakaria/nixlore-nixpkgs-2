From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ansible_2_9: 2.9.12 -> 2.9.19
Date: Fri, 02 Apr 2021 00:07:36 +0000
Message-ID: <118290.patch.1b89b9fce820@nixpkgs.nixlore.dev>
In-Reply-To: <118290@nixpkgs.nixlore.dev>
References: <118290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118290/commits/1b89b9fce8208026ad1b6ed6e99499d41c80d6d9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/2.9.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/2.9.nix b/pkgs/development/python-modules/ansible/2.9.nix
index 5bba6295e377..b6411f3816a4 100644
--- a/pkgs/development/python-modules/ansible/2.9.nix
+++ b/pkgs/development/python-modules/ansible/2.9.nix
@@ -19,13 +19,13 @@
 
 buildPythonPackage rec {
   pname = "ansible";
-  version = "2.9.12";
+  version = "2.9.19";
 
   src = fetchFromGitHub {
     owner = "ansible";
     repo = "ansible";
     rev = "v${version}";
-    sha256 = "0c794k0cyl54807sh9in0l942ah6g6wlz5kf3qvy5lhd581zlgyb";
+    sha256 = "sha256-qzMqX73GpMIuK+YWy2LG8WJ9SC8xO79nUe3DM9ZFmF0=";
   };
 
   postPatch = ''
