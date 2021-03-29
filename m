From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] all-packages: add nullfs
Date: Mon, 29 Mar 2021 17:04:10 +0000
Message-ID: <117955.patch.8c7e5e81dfa4@nixpkgs.nixlore.dev>
In-Reply-To: <117955@nixpkgs.nixlore.dev>
References: <117955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117955/commits/8c7e5e81dfa49c17c0a60a0a6238158c5fb6fac0
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 32465fce9af2..eec5cf27e37d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30599,4 +30599,6 @@ in
   lc3tools = callPackage ../development/tools/lc3tools {};
 
   zktree = callPackage ../applications/misc/zktree {};
+
+  nullfs = callPackage ../tools/filesystems/nullfs {};
 }
