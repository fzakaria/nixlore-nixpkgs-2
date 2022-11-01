From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvpn: 2.5.6 -> 2.5.8
Date: Tue, 01 Nov 2022 08:15:40 +0000
Message-ID: <198902.patch.2b24d0d98ec3@nixpkgs.nixlore.dev>
In-Reply-To: <198902@nixpkgs.nixlore.dev>
References: <198902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198902/commits/2b24d0d98ec34f49c64b3c1ca9197943a56325e7
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openvpn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/openvpn/default.nix b/pkgs/tools/networking/openvpn/default.nix
index f6d4590e3185..d13ea566910b 100644
--- a/pkgs/tools/networking/openvpn/default.nix
+++ b/pkgs/tools/networking/openvpn/default.nix
@@ -81,8 +81,8 @@ in
   };
 
   openvpn = generic {
-    version = "2.5.6";
-    sha256 = "0gdd88rcan9vfiwkzsqn6fxxdim7kb1bsxrcra59c5xksprpwfik";
+    version = "2.5.8";
+    sha256 = "1cixqm4gn2d1v8qkbww75j30fzvxz13gc7whcmz54i0x4fvibwx6";
     extraBuildInputs = [ openssl ];
   };
 }
