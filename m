From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! fixup! nixos/murmur: add user, group options
Date: Sat, 31 Oct 2020 12:00:29 +0000
Message-ID: <102224.patch.332068e94b6b@nixpkgs.nixlore.dev>
In-Reply-To: <102224@nixpkgs.nixlore.dev>
References: <102224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102224/commits/332068e94b6b1a05761d7803eaaed64b86afb93d
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/murmur.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index 033a6980b67c..6938c7351c75 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -67,7 +67,7 @@ in
 
       iniPath = mkOption {
         type = types.str;
-        default = "/run/murmur/murmur.ini";
+        default = "/run/murmur/murmurd.ini";
         description = "-ini argument to pass to murmurd";
       };
 
