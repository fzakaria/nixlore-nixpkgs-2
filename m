From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] release/package-config: update package set versions
Date: Fri, 04 Dec 2020 09:00:26 +0000
Message-ID: <105857.patch.534223201d8c@nixpkgs.nixlore.dev>
In-Reply-To: <105857@nixpkgs.nixlore.dev>
References: <105857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105857/commits/534223201d8c00b0bc38d3c806d838fef469a127
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS-search uses a list with outdated packages sets because it needs to stay
compatible with stable branches
---
 pkgs/top-level/packages-config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index 4746f6299429..52ad7aecd284 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -27,15 +27,15 @@
     "quicklispPackagesSBCL"
     "rPackages"
     "apacheHttpdPackages_2_4"
-    "zabbix44"
+    "zabbix50"
     "zabbix40"
     "zabbix30"
     "fusePackages"
     "nvidiaPackages"
     "sourceHanPackages"
     "atomPackages"
-    "emacs25Packages"
     "emacs26Packages"
+    "emacs27Packages"
     "steamPackages"
     "ut2004Packages"
     "zeroadPackages"
