From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appflowy: 0.2.1 -> 0.2.2
Date: Fri, 16 Jun 2023 08:53:14 +0000
Message-ID: <238063.patch.be8e90982033@nixpkgs.nixlore.dev>
In-Reply-To: <238063@nixpkgs.nixlore.dev>
References: <238063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238063/commits/be8e909820333036397365e8ab56b74b8f0f9390
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/appflowy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
index ece57a682912..cde50dc485ea 100644
--- a/pkgs/applications/office/appflowy/default.nix
+++ b/pkgs/applications/office/appflowy/default.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "appflowy";
-  version = "0.2.1";
+  version = "0.2.2";
 
   src = fetchzip {
     url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${version}/AppFlowy_x86_64-unknown-linux-gnu_ubuntu-20.04.tar.gz";
-    sha256 = "sha256-8+zT/CVG40y63Q0hjrgpuYrhWPFp6W4DaR4d+X0FMlU=";
+    sha256 = "sha256-WOq+phZlvmXd/kDchP9RjyCE362hDR20cqNZMxgxVdM=";
     stripRoot = false;
   };
 
