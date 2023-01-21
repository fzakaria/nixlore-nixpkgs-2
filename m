From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "nixVersions.stable: 2.12 -> 2.13"
Date: Sat, 21 Jan 2023 23:06:27 +0000
Message-ID: <212010.patch.7647478d84eb@nixpkgs.nixlore.dev>
In-Reply-To: <212010@nixpkgs.nixlore.dev>
References: <212010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212010/commits/7647478d84ebc4ff61636f4ce5fe68829f089797
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 956bc25a803ac00394f2a6d98b7a901ab3065dcf.

broke the tarball job
---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 514843790c21..d8dba67d39b0 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -111,7 +111,7 @@ in lib.makeExtensible (self: {
     sha256 = "sha256-uXh4+xjJUHQSCg+LHh6+SSYtMdjKQiTXMZ4uZFwzdq4=";
   };
 
-  stable = self.nix_2_13;
+  stable = self.nix_2_12;
 
   unstable = self.stable;
 })
