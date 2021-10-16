From: "Iury Fukuda" <zbioe@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] kumactl: review changes
Date: Sat, 16 Oct 2021 09:15:09 +0000
Message-ID: <141858.patch.892b33f90b95@nixpkgs.nixlore.dev>
In-Reply-To: <141858@nixpkgs.nixlore.dev>
References: <141858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141858/commits/892b33f90b95a83d970991b70b7f836e467b6052
X-GitHub-Login: zbioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kumactl/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kumactl/default.nix b/pkgs/applications/networking/cluster/kumactl/default.nix
index f62f926efa6b..57ff2c9c9755 100644
--- a/pkgs/applications/networking/cluster/kumactl/default.nix
+++ b/pkgs/applications/networking/cluster/kumactl/default.nix
@@ -1,10 +1,9 @@
 { lib, fetchFromGitHub, buildGoModule }:
 
 let
-  version = "1.3.1";
-in buildGoModule {
-  inherit version;
+in buildGoModule rec {
   pname = "kumactl";
+  version = "1.3.1";
   src = fetchFromGitHub {
     owner = "kumahq";
     repo = "kuma";
