From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] aefs: mark as broken on Darwin
Date: Thu, 11 Aug 2022 22:51:47 +0000
Message-ID: <186180.patch.f81b9746801e@nixpkgs.nixlore.dev>
In-Reply-To: <186180@nixpkgs.nixlore.dev>
References: <186180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186180/commits/f81b9746801edfb04a4469cc3e350937244e2af7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/aefs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/filesystems/aefs/default.nix b/pkgs/tools/filesystems/aefs/default.nix
index bdc9eeeefe90..5364b62c29cc 100644
--- a/pkgs/tools/filesystems/aefs/default.nix
+++ b/pkgs/tools/filesystems/aefs/default.nix
@@ -37,5 +37,6 @@ stdenv.mkDerivation {
     maintainers = [ maintainers.eelco ];
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
+    broken = stdenv.isDarwin;
   };
 }
