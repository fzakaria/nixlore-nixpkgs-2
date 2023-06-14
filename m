From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scaleway-cli: 2.15.0 -> 2.16.0
Date: Wed, 14 Jun 2023 01:21:01 +0000
Message-ID: <237661.patch.ad1cd54cfeb0@nixpkgs.nixlore.dev>
In-Reply-To: <237661@nixpkgs.nixlore.dev>
References: <237661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237661/commits/ad1cd54cfeb0ea1e126d4a4dd70f25bab2641047
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/scaleway-cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/scaleway-cli/default.nix b/pkgs/tools/admin/scaleway-cli/default.nix
index 785fe3c975df..c9a96f51b7f1 100644
--- a/pkgs/tools/admin/scaleway-cli/default.nix
+++ b/pkgs/tools/admin/scaleway-cli/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "scaleway-cli";
-  version = "2.15.0";
+  version = "2.16.0";
 
   src = fetchFromGitHub {
     owner = "scaleway";
     repo = "scaleway-cli";
     rev = "v${version}";
-    sha256 = "sha256-iKyUtUm+vDwHZmjoeNTEE3rabw0krSganaHiEIN9BWE=";
+    sha256 = "sha256-QOY+K+LktjFRzMKCPimGXPe3UvgWJxWB8nNb+uf2y3I=";
   };
 
-  vendorHash = "sha256-m03VMzLCBASn0O66Zh/E7UlC6GmgghgY0rdcKadL3mk=";
+  vendorHash = "sha256-Gt+fQfYIPCTxtyA1RUk9uVlvlIM5IIF5URK3C6IFQew=";
 
   ldflags = [
     "-w"
