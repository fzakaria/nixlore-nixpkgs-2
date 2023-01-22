From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixUnstable: bump to latest nix version
Date: Sun, 22 Jan 2023 10:18:57 +0000
Message-ID: <212069.patch.0288f68c8331@nixpkgs.nixlore.dev>
In-Reply-To: <212069@nixpkgs.nixlore.dev>
References: <212069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212069/commits/0288f68c83318b9befb160059bbce34fae3d69eb
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index d8dba67d39b0..73e715bddb38 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -113,5 +113,5 @@ in lib.makeExtensible (self: {
 
   stable = self.nix_2_12;
 
-  unstable = self.stable;
+  unstable = self.nix_2_13;
 })
