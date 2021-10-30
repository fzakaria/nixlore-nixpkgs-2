From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fix: add tor-insecure to nixos/modules/misc/ids.nix
Date: Sat, 30 Oct 2021 18:09:59 +0000
Message-ID: <143875.patch.07a32e05ff28@nixpkgs.nixlore.dev>
In-Reply-To: <143875@nixpkgs.nixlore.dev>
References: <143875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143875/commits/07a32e05ff2845ca9baaa5e9781e660392a95be5
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index f392ca52566f..674566d90ec2 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -656,6 +656,7 @@ in
       hqplayer = 319;
       moonraker = 320;
       distcc = 321;
+      tor-insecure = 322;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
