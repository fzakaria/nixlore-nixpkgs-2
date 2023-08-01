From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plistwatch: unstable-2020-12-22 -> unstable-2023-06-22
Date: Tue, 01 Aug 2023 03:19:40 +0000
Message-ID: <246478.patch.875d14e695f6@nixpkgs.nixlore.dev>
In-Reply-To: <246478@nixpkgs.nixlore.dev>
References: <246478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246478/commits/875d14e695f62c1cbcc91c571f62898e5e68d885
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/plistwatch/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/plistwatch/default.nix b/pkgs/os-specific/darwin/plistwatch/default.nix
index 852c9c23aa9b..0c99363510c8 100644
--- a/pkgs/os-specific/darwin/plistwatch/default.nix
+++ b/pkgs/os-specific/darwin/plistwatch/default.nix
@@ -5,16 +5,16 @@
 
 buildGoModule rec {
   pname = "plistwatch";
-  version = "unstable-2020-12-22";
+  version = "unstable-2023-06-22";
 
   src = fetchFromGitHub {
     owner = "catilac";
     repo = "plistwatch";
-    rev = "c3a9afd8d3e5ffa8dcc379770bc4216bae88a671";
-    sha256 = "0a5rfmpy6h06p02z9gdilh7vr3h9cc6n6zzygpjk6zvnqs3mm3vx";
+    rev = "34d808c1509eea22fe88a2dbb6f0a1669a2a5b23";
+    hash = "sha256-kMHi5xKbiwO+/6Eb8oJz7ECoUybFE+IUDz7VfJueB3g=";
   };
 
-  vendorSha256 = "sha256-Layg1axFN86OFgxEyNFtIlm6Jtx317jZb/KH6IjJ8e4=";
+  vendorHash = "sha256-Layg1axFN86OFgxEyNFtIlm6Jtx317jZb/KH6IjJ8e4=";
 
   #add missing dependencies and hashes
   patches = [ ./go-modules.patch ];
