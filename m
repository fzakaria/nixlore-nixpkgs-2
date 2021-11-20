From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/hibernate: set memorySize to 2G
Date: Sat, 20 Nov 2021 18:36:15 +0000
Message-ID: <146783.patch.471183f245c3@nixpkgs.nixlore.dev>
In-Reply-To: <146783@nixpkgs.nixlore.dev>
References: <146783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146783/commits/471183f245c3dd85221f5821d570d4fb84c52d5a
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hibernate.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/hibernate.nix b/nixos/tests/hibernate.nix
index 4f05b99a5a11..fc6857e2fd02 100644
--- a/nixos/tests/hibernate.nix
+++ b/nixos/tests/hibernate.nix
@@ -51,6 +51,7 @@ in makeTest {
         connect-timeout = 1
       '';
 
+      virtualisation.memorySize = 2048;
       virtualisation.diskSize = 8 * 1024;
       virtualisation.emptyDiskImages = [
         # Small root disk for installer
