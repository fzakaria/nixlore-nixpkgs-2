From: "Eric Bailey" <eric@ericb.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] helm-secrets: 3.4.1 -> 3.5.0
Date: Fri, 12 Mar 2021 19:00:29 +0000
Message-ID: <116085.patch.2dbf082e8d1c@nixpkgs.nixlore.dev>
In-Reply-To: <116085@nixpkgs.nixlore.dev>
References: <116085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116085/commits/2dbf082e8d1c32aa63135ebe7ed2d084a13aea1c
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/helm/plugins/helm-secrets.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix
index d53abe3569c5..bef5d230ece3 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "helm-secrets";
-  version = "3.4.1";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "jkroepke";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-EXCr0QjupsBBKTm6Opw5bcNwAD4FGGyOiqaa8L91/OI=";
+    hash = "sha256-EXCr0QjupsBBKTm6Opw5bcNwAD4FGGyOiqaa8L91/OI=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
