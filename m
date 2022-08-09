From: "Paul Haerle" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix whitespace
Date: Tue, 09 Aug 2022 22:53:50 +0000
Message-ID: <185849.patch.2234c934d120@nixpkgs.nixlore.dev>
In-Reply-To: <185849@nixpkgs.nixlore.dev>
References: <185849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185849/commits/2234c934d1205400392bf51d72d42f608eacdc63
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 944a46637360c0235fb9e338bdc8349fefac1ab0)
---
 nixos/modules/tasks/filesystems/zfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 35e3995e874b..da960cca1959 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -713,7 +713,7 @@ in
             Type = "oneshot";
             RemainAfterExit = true;
           };
-          
+
           path = lib.optionals (cfgExpandOnBoot == "all") [ cfgZfs.package ];
 
           script = ''
