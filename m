From: "polynomialspace" <github@polynomial.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update git sha after upstream v2.1.2 retag
Date: Thu, 23 Jun 2022 19:06:36 +0000
Message-ID: <178786.patch.694494c455f5@nixpkgs.nixlore.dev>
In-Reply-To: <178786@nixpkgs.nixlore.dev>
References: <178786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178786/commits/694494c455f5cc21537bbec056c8163b053d5d4e
X-GitHub-Login: polynomialspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see: https://github.com/containers/conmon/commit/2bc95ee697e87d5f7b77063cf83fc32739addafe
---
 pkgs/applications/virtualization/conmon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/conmon/default.nix b/pkgs/applications/virtualization/conmon/default.nix
index 1236775ac67d..2a9f1a27c3d5 100644
--- a/pkgs/applications/virtualization/conmon/default.nix
+++ b/pkgs/applications/virtualization/conmon/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     owner = "containers";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-WxRMY43Z9OytY1kc91VVmqLn5cl0UC/0Zj8x3vpsaBQ=";
+    sha256 = "sha256-KDAm+Djk1AaA3zXhxywT6HknT0tVCEZLS27nO9j/WgM=";
   };
 
   nativeBuildInputs = [ pkg-config ];
