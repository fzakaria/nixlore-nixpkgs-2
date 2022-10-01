From: "Curtis John" <admin@curtisrayjohn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] kns: version tag to unstable
Date: Sat, 01 Oct 2022 22:48:06 +0000
Message-ID: <193995.patch.af41e1d01871@nixpkgs.nixlore.dev>
In-Reply-To: <193995@nixpkgs.nixlore.dev>
References: <193995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193995/commits/af41e1d01871ff11c396e1d74be126b508453f15
X-GitHub-Login: crutonjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kns/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kns/default.nix b/pkgs/applications/networking/cluster/kns/default.nix
index e25528134716..82171498246f 100644
--- a/pkgs/applications/networking/cluster/kns/default.nix
+++ b/pkgs/applications/networking/cluster/kns/default.nix
@@ -2,7 +2,7 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "kns";
-  version = "50b6370c88136a580599c913f0fae2cb24981dc1";
+  version = "unstable-2022-03-03";
 
   src = fetchFromGitHub {
     owner = "blendle";
