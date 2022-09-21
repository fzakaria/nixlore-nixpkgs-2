From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubikey-manager: set `meta.mainProgram`
Date: Wed, 21 Sep 2022 05:43:17 +0000
Message-ID: <192187.patch.e1d61de7a8f7@nixpkgs.nixlore.dev>
In-Reply-To: <192187@nixpkgs.nixlore.dev>
References: <192187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192187/commits/e1d61de7a8f7d6fc531a30f51ba224bd34fb9b9c
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/yubikey-manager/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/yubikey-manager/default.nix b/pkgs/tools/misc/yubikey-manager/default.nix
index d2c665670128..0d73b826a667 100644
--- a/pkgs/tools/misc/yubikey-manager/default.nix
+++ b/pkgs/tools/misc/yubikey-manager/default.nix
@@ -68,5 +68,6 @@ python3Packages.buildPythonPackage rec {
     license = licenses.bsd2;
     platforms = platforms.unix;
     maintainers = with maintainers; [ benley lassulus pinpox ];
+    mainProgram = "ykman";
   };
 }
