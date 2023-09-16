From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kraft: 0.6.6 -> 0.6.7
Date: Sat, 16 Sep 2023 13:31:39 +0000
Message-ID: <255473.patch.a82e3f6adb01@nixpkgs.nixlore.dev>
In-Reply-To: <255473@nixpkgs.nixlore.dev>
References: <255473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255473/commits/a82e3f6adb01226742b3f0ad4f71b524d7f6f3e0
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/unikraft/kraftkit/compare/v0.6.6...0.6.7
Changelog: https://github.com/unikraft/kraftkit/releases/tag/v0.6.7
Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/applications/virtualization/kraft/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/kraft/default.nix b/pkgs/applications/virtualization/kraft/default.nix
index 3cd50c0ea545..baa84dc771a5 100644
--- a/pkgs/applications/virtualization/kraft/default.nix
+++ b/pkgs/applications/virtualization/kraft/default.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "kraftkit";
-  version = "0.6.6";
+  version = "0.6.7";
 
   src = fetchFromGitHub {
     owner = "unikraft";
     repo = "kraftkit";
     rev = "v${version}";
-    hash = "sha256-3dI3F1cCeLEOd+zusWUDZWLrVaaKHXzwOL/mF/yPZC8=";
+    hash = "sha256-qO7kGkqAIuEtu25uWhqu5t3yecpYQHEIp/Ky9e8VkWY=";
   };
 
-  vendorHash = "sha256-4zciooCUNVLTQ/0tctqV3hExR5vRY5VumHzGtL8xdws=";
+  vendorHash = "sha256-Ijhwu17j2iOVekAn9iHVV849ZMrGxgnnZ8DLREeSIzA=";
 
   ldflags = [
     "-s"
@@ -35,6 +35,7 @@ buildGoModule rec {
   meta = {
     description = "Build and use highly customized and ultra-lightweight unikernel VMs";
     homepage = "https://github.com/unikraft/kraftkit";
+    changelog = "https://github.com/unikraft/kraftkit/releases/tag/v${version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ dit7ya mfrw ];
     mainProgram = "kraft";
