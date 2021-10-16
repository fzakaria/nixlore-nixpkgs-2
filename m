From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update pkgs/applications/networking/cluster/kumactl/default.nix
Date: Sat, 16 Oct 2021 09:15:08 +0000
Message-ID: <141858.patch.d2e68e7e4905@nixpkgs.nixlore.dev>
In-Reply-To: <141858@nixpkgs.nixlore.dev>
References: <141858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141858/commits/d2e68e7e49052d45e7e57fecba23b407c336262e
X-GitHub-Login: zbioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kumactl/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kumactl/default.nix b/pkgs/applications/networking/cluster/kumactl/default.nix
index f62f926efa6b..d13db27444fb 100644
--- a/pkgs/applications/networking/cluster/kumactl/default.nix
+++ b/pkgs/applications/networking/cluster/kumactl/default.nix
@@ -1,10 +1,9 @@
 { lib, fetchFromGitHub, buildGoModule }:
 
-let
-  version = "1.3.1";
-in buildGoModule {
-  inherit version;
+buildGoModule rec {
   pname = "kumactl";
+  version = "1.3.1";
+
   src = fetchFromGitHub {
     owner = "kumahq";
     repo = "kuma";
