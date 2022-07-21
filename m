From: "Michal" <michal@tar.black>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: ihatethefrench -> not-my-segfault
Date: Thu, 21 Jul 2022 22:25:59 +0000
Message-ID: <182393.patch.443ce157a86a@nixpkgs.nixlore.dev>
In-Reply-To: <182393@nixpkgs.nixlore.dev>
References: <182393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182393/commits/443ce157a86a85b82f11050b0b5fad97551b217a
X-GitHub-Login: notmysegv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         | 4 ++--
 pkgs/development/tools/sshs/default.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 69700f081622..017265b9ad42 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5393,10 +5393,10 @@
     githubId = 40234257;
     name = "ilkecan bozdogan";
   };
-  ihatethefrench =  {
+  not-my-segfault =  {
     email = "michal@tar.black";
     matrix = "@michal:tar.black";
-    github = "ihatethefrench";
+    github = "not-my-segfault";
     githubId = 30374463;
     name = "Michal S.";
   };
diff --git a/pkgs/development/tools/sshs/default.nix b/pkgs/development/tools/sshs/default.nix
index 76cd63876ad8..af06bc9acadb 100644
--- a/pkgs/development/tools/sshs/default.nix
+++ b/pkgs/development/tools/sshs/default.nix
@@ -27,6 +27,6 @@ buildGoModule rec {
     description = "Terminal user interface for SSH";
     homepage = "https://github.com/quantumsheep/sshs";
     license = licenses.mit;
-    maintainers = with maintainers; [ ihatethefrench ];
+    maintainers = with maintainers; [ not-my-segfault ];
   };
 }
