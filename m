From: "PassiveLemon" <lemonl3mn@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] top-level package
Date: Tue, 27 Jun 2023 01:02:33 +0000
Message-ID: <240023.patch.0d1b5c25b3fa@nixpkgs.nixlore.dev>
In-Reply-To: <240023@nixpkgs.nixlore.dev>
References: <240023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240023/commits/0d1b5c25b3faca184429e6649a61327c5089d0bb
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0cae1ec5ec64..d6e464a6ba88 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41077,4 +41077,6 @@ with pkgs;
   reindeer = callPackage ../development/tools/reindeer { };
 
   charasay = callPackage ../tools/misc/charasay { };
+
+  gdlauncher = callPackage ../games/gdlauncher { };
 }
