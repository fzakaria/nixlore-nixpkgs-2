From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/os-specific/linux/waydroid/default.nix
Date: Mon, 19 Dec 2022 10:23:37 +0000
Message-ID: <206833.patch.791c45adacf5@nixpkgs.nixlore.dev>
In-Reply-To: <206833@nixpkgs.nixlore.dev>
References: <206833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206833/commits/791c45adacf5b942e78768e4a5a38aedde00d660
X-GitHub-Login: ChemicalXandco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/waydroid/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/waydroid/default.nix b/pkgs/os-specific/linux/waydroid/default.nix
index d9e1ff3ce7c2..3ed99073d1cd 100644
--- a/pkgs/os-specific/linux/waydroid/default.nix
+++ b/pkgs/os-specific/linux/waydroid/default.nix
@@ -50,7 +50,6 @@ python3Packages.buildPythonApplication rec {
       python3Packages.gbinder-python
       python3Packages.pygobject3
       python3Packages.pyclip
-      bash
       gawk
       kmod
       lxc
