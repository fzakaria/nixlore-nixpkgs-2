From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] error: 'mysql' has been renamed to/replaced by 'mariadb'
Date: Tue, 27 Sep 2022 17:41:32 +0000
Message-ID: <193217.patch.aded19fb3bb2@nixpkgs.nixlore.dev>
In-Reply-To: <193217@nixpkgs.nixlore.dev>
References: <193217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193217/commits/aded19fb3bb2b8fd84c4c837de08bf1926397486
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-small.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 1d51b4e7f28f..8367610fb7f7 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -69,7 +69,7 @@ in rec {
       imagemagick
       jdk
       linux
-      mysql
+      mariadb
       nginx
       nodejs
       openssh
