From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Revert "Revert "nixVersions.stable: 2.12 -> 2.13""
Date: Thu, 26 Jan 2023 12:25:22 +0000
Message-ID: <212769.patch.c71e0d662d01@nixpkgs.nixlore.dev>
In-Reply-To: <212769@nixpkgs.nixlore.dev>
References: <212769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212769/commits/c71e0d662d01ae1feb26569cb10d9e5cfbe50593
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 89181b4e093b4b7af76cb3d21f4f8f40773b2255.
---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index e0c880528793..8f43b9b172ab 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -111,7 +111,7 @@ in lib.makeExtensible (self: {
     sha256 = "sha256-MtVatZVsV+dtjdD4AC4bztrnDFas+WZYHzQMt41FwzU=";
   };
 
-  stable = self.nix_2_12;
+  stable = self.nix_2_13;
 
   unstable = self.nix_2_13;
 })
