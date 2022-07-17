From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigal: add `setuptools` to deps
Date: Sun, 17 Jul 2022 07:21:33 +0000
Message-ID: <181809.patch.d6aaade25550@nixpkgs.nixlore.dev>
In-Reply-To: <181809@nixpkgs.nixlore.dev>
References: <181809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181809/commits/d6aaade25550bc7892bea209927eafefe29ec966
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b622a654771b41fe0e7e8d1902846ff28e400fba)
---
 pkgs/applications/misc/sigal/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/sigal/default.nix b/pkgs/applications/misc/sigal/default.nix
index e8d382bbf21b..832ff337ad79 100644
--- a/pkgs/applications/misc/sigal/default.nix
+++ b/pkgs/applications/misc/sigal/default.nix
@@ -28,6 +28,8 @@ python3.pkgs.buildPythonApplication rec {
     feedgenerator
     zopfli
     cryptography
+
+    setuptools # needs pkg_resources
   ];
 
   checkInputs = [
