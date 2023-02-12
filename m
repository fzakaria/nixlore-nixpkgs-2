From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gavin-bc: mark as broken on Darwin
Date: Sun, 12 Feb 2023 21:15:00 +0000
Message-ID: <216062.patch.bdbd0acd201a@nixpkgs.nixlore.dev>
In-Reply-To: <216062@nixpkgs.nixlore.dev>
References: <216062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216062/commits/bdbd0acd201ad3261f5fc5041ce469f3348efb1f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gavin-bc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/gavin-bc/default.nix b/pkgs/tools/misc/gavin-bc/default.nix
index 0ccfbc2f9dfc..a5a7e64d27a7 100644
--- a/pkgs/tools/misc/gavin-bc/default.nix
+++ b/pkgs/tools/misc/gavin-bc/default.nix
@@ -21,5 +21,6 @@ stdenv.mkDerivation (self: {
     license = lib.licenses.bsd2;
     maintainers = [ lib.maintainers.AndersonTorres ];
     platforms = lib.platforms.unix;
+    broken = stdenv.isDarwin;
   };
 })
