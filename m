From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudlog: 2.9.0 -> 3.1.0
Date: Wed, 02 Dec 2026 06:26:07 +0000
Message-ID: <596446.patch.eb5b24b8238d@nixpkgs.nixlore.dev>
In-Reply-To: <596446@nixpkgs.nixlore.dev>
References: <596446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596446/commits/eb5b24b8238d031af4f0a697f5b993862a077941
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudlog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloudlog/package.nix b/pkgs/by-name/cl/cloudlog/package.nix
index 9e571166d1d3..997a6855387b 100644
--- a/pkgs/by-name/cl/cloudlog/package.nix
+++ b/pkgs/by-name/cl/cloudlog/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "cloudlog";
-  version = "2.9.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "magicbug";
     repo = "Cloudlog";
     rev = version;
-    hash = "sha256-eD8sIf5gJd/5OfD1L0P4N1xvTI7YsSRyC4TJ5YyEdjM=";
+    hash = "sha256-pBePWmnkmp4LH3L4dbWv1IF1vBZdrJoKkWeqT5yN4uQ=";
   };
 
   postPatch = ''
