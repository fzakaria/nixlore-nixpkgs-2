From: "busti" <oss@busti.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix bumblebee url
Date: Thu, 03 Feb 2022 21:37:06 +0000
Message-ID: <158045.patch.11230580357a@nixpkgs.nixlore.dev>
In-Reply-To: <158045@nixpkgs.nixlore.dev>
References: <158045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158045/commits/11230580357a0cc2f1608a6e8753b17f54d2dc9c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 252fdf2cb939b6532e64679c9c085aab1ab886bc)
---
 pkgs/tools/X11/bumblebee/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/bumblebee/default.nix b/pkgs/tools/X11/bumblebee/default.nix
index 48d28562c207..534099ea5ac4 100644
--- a/pkgs/tools/X11/bumblebee/default.nix
+++ b/pkgs/tools/X11/bumblebee/default.nix
@@ -58,7 +58,7 @@ in stdenv.mkDerivation rec {
   version = "3.2.1";
 
   src = fetchurl {
-    url = "https://bumblebee-project.org/${pname}-${version}.tar.gz";
+    url = "https://www.bumblebee-project.org/${pname}-${version}.tar.gz";
     sha256 = "03p3gvx99lwlavznrpg9l7jnl1yfg2adcj8jcjj0gxp20wxp060h";
   };
 
