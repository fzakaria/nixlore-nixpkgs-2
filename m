From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/security/apparmor: utillinux -> util-linux
Date: Mon, 17 May 2021 15:16:55 +0000
Message-ID: <123375.patch.e2cf342ba9b7@nixpkgs.nixlore.dev>
In-Reply-To: <123375@nixpkgs.nixlore.dev>
References: <123375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123375/commits/e2cf342ba9b72d93d497d562cf6219fdcc79cb54
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/apparmor.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
index 9bd909aa50bc..be1b0362fc13 100644
--- a/nixos/modules/security/apparmor.nix
+++ b/nixos/modules/security/apparmor.nix
@@ -133,7 +133,7 @@ in
 
           parser = ${pkgs.apparmor-parser}/bin/apparmor_parser
           ldd = ${pkgs.glibc.bin}/bin/ldd
-          logger = ${pkgs.utillinux}/bin/logger
+          logger = ${pkgs.util-linux}/bin/logger
 
           # customize how file ownership permissions are presented
           # 0 - off
