From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix: 2.13.3 -> 2.15.1
Date: Mon, 22 May 2023 15:18:05 +0000
Message-ID: <233439.patch.4ebf00ed431b@nixpkgs.nixlore.dev>
In-Reply-To: <233439@nixpkgs.nixlore.dev>
References: <233439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233439/commits/4ebf00ed431b64f8ce0c91634116bcc37b687476
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index a9d078d5ebd7..7b727964d0ae 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -204,7 +204,7 @@ in lib.makeExtensible (self: {
     else
       nix;
 
-  stable = self.nix_2_13;
+  stable = self.nix_2_15;
 
   unstable = self.nix_2_16;
 })
