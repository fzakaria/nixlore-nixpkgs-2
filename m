From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixVersions.nix_2_10: init at 2.10.2
Date: Tue, 12 Jul 2022 02:07:12 +0000
Message-ID: <181180.patch.778863cbaa3a@nixpkgs.nixlore.dev>
In-Reply-To: <181180@nixpkgs.nixlore.dev>
References: <181180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181180/commits/778863cbaa3a94e63f1114f2129300ce8ca0c1a1
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index d9faa079cfb6..68b8b4d4f6d9 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -91,6 +91,11 @@ in lib.makeExtensible (self: {
     sha256 = "sha256-uZCaBo9rdWRO/AlQMvVVjpAwzYijB2H5KKQqde6eHkg=";
   };
 
+  nix_2_10 = common {
+    version = "2.10.2";
+    sha256 = "sha256-/8zlkXoZEZd+LgJq5xw8h+u2STqeKLrGTARZklE3CP8=";
+  };
+
   stable = self.nix_2_9;
 
   unstable = self.stable;
