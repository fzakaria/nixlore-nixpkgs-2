From: "Christian Bourjau" <christian.bourjau@quantco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] micromamba: 0.24.0 -> 0.25.0
Date: Sat, 10 Sep 2022 08:09:30 +0000
Message-ID: <190645.patch.e02ab798c2f9@nixpkgs.nixlore.dev>
In-Reply-To: <190645@nixpkgs.nixlore.dev>
References: <190645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190645/commits/e02ab798c2f951a21219e3e1727a4646064232c6
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes can be found at https://github.com/mamba-org/mamba/releases/tag/2022.07.26
---
 pkgs/tools/package-management/micromamba/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/micromamba/default.nix b/pkgs/tools/package-management/micromamba/default.nix
index 70443695e0ff..305e996e0d71 100644
--- a/pkgs/tools/package-management/micromamba/default.nix
+++ b/pkgs/tools/package-management/micromamba/default.nix
@@ -44,13 +44,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "micromamba";
-  version = "0.24.0";
+  version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "mamba-org";
     repo = "mamba";
     rev = "micromamba-" + version;
-    sha256 = "sha256-CszDmt3SElHo1D2sNy2tPhZ43YD3pDjT8+fp2PVk+7Y=";
+    sha256 = "sha256-aTScTM1jX1WIrAVkAvp37fMa+05teLJnVdyIwtYq7mY=";
   };
 
   nativeBuildInputs = [ cmake ];
