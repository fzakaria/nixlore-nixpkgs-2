From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: Add default for option hostName
Date: Sat, 30 Jul 2022 14:53:01 +0000
Message-ID: <183977.patch.3f950393d802@nixpkgs.nixlore.dev>
In-Reply-To: <183977@nixpkgs.nixlore.dev>
References: <183977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183977/commits/3f950393d80280d6cf6c33238c1f0aa66b658543
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 7f998207c434..d4a1d213b08d 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -228,6 +228,8 @@ in {
     hostName = mkOption {
       type = types.str;
       description = lib.mdDoc "FQDN for the nextcloud instance.";
+      default = "localhost";
+      example = "nextcloud.yourdomain.org";
     };
     home = mkOption {
       type = types.str;
