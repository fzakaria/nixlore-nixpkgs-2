From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cdemu: add types
Date: Fri, 05 Feb 2021 09:39:59 +0000
Message-ID: <112000.patch.4cf63ef007fd@nixpkgs.nixlore.dev>
In-Reply-To: <112000@nixpkgs.nixlore.dev>
References: <112000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112000/commits/4cf63ef007fd1dace234b70726555503198c0ccc
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/cdemu.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/programs/cdemu.nix b/nixos/modules/programs/cdemu.nix
index a59cd93cadfc..142e29342405 100644
--- a/nixos/modules/programs/cdemu.nix
+++ b/nixos/modules/programs/cdemu.nix
@@ -16,18 +16,21 @@ in {
         '';
       };
       group = mkOption {
+        type = types.str;
         default = "cdrom";
         description = ''
           Group that users must be in to use <command>cdemu</command>.
         '';
       };
       gui = mkOption {
+        type = types.bool;
         default = true;
         description = ''
           Whether to install the <command>cdemu</command> GUI (gCDEmu).
         '';
       };
       image-analyzer = mkOption {
+        type = types.bool;
         default = true;
         description = ''
           Whether to install the image analyzer.
