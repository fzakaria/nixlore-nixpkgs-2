From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix: add tor-insecure to nixos/modules/misc/ids.nix (2)
Date: Sat, 30 Oct 2021 18:10:00 +0000
Message-ID: <143875.patch.4d9564dcb632@nixpkgs.nixlore.dev>
In-Reply-To: <143875@nixpkgs.nixlore.dev>
References: <143875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143875/commits/4d9564dcb6329193134c3b7bb439ab7cb40fc7e2
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 674566d90ec2..9b57e872e1bc 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -351,6 +351,7 @@ in
       hqplayer = 319;
       moonraker = 320;
       distcc = 321;
+      tor-insecure = 322;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
