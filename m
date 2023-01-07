From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.platforms: add 32bit and 64bit
Date: Sat, 07 Jan 2023 10:25:46 +0000
Message-ID: <209448.patch.85abd1deb6a9@nixpkgs.nixlore.dev>
In-Reply-To: <209448@nixpkgs.nixlore.dev>
References: <209448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209448/commits/85abd1deb6a9cad539bbcd42f1aa74e1f487de85
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 5b3bf2630b6d..941a8808b167 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -168,6 +168,8 @@ in
   loongarch64 = filterDoubles predicates.isLoongArch64;
   js = filterDoubles predicates.isJavaScript;
 
+  "32bit" = filterDoubles predicates.is32bit;
+  "64bit" = filterDoubles predicates.is64bit;
   bigEndian = filterDoubles predicates.isBigEndian;
   littleEndian = filterDoubles predicates.isLittleEndian;
 
