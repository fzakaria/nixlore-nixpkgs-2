From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixosTests.deepin: raise virtualisation.memorySize to 2048
Date: Thu, 29 Jun 2023 05:19:31 +0000
Message-ID: <240467.patch.f633ed072aa7@nixpkgs.nixlore.dev>
In-Reply-To: <240467@nixpkgs.nixlore.dev>
References: <240467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240467/commits/f633ed072aa77fefbc97f0e6f5d0079283f53719
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/deepin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/deepin.nix b/nixos/tests/deepin.nix
index 0fe93486b6cb..acec27ca1c42 100644
--- a/nixos/tests/deepin.nix
+++ b/nixos/tests/deepin.nix
@@ -10,6 +10,8 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       ./common/user-account.nix
     ];
 
+    virtualisation.memorySize = 2048;
+
     services.xserver.enable = true;
 
     services.xserver.displayManager = {
