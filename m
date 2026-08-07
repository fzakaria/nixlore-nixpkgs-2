From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python314Packages.rumps: fix version date
Date: Fri, 07 Aug 2026 01:26:15 +0000
Message-ID: <550063.patch.5adb1782341c@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/5adb1782341cf532d40f7c737339c4636d443d0d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260807012615.2jM1jPWR_Lz0JFC2EiacEb2t3MesKkyubCFhAO3GNWY@z>

https://github.com/jaredks/rumps/commit/8730e7cff5768dfabecff478c0d5e3688862c1c6 was made at 2024-04-02
---
 pkgs/development/python-modules/rumps/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rumps/default.nix b/pkgs/development/python-modules/rumps/default.nix
index 8086015b8d86..93e6a0bda32d 100644
--- a/pkgs/development/python-modules/rumps/default.nix
+++ b/pkgs/development/python-modules/rumps/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "rumps";
-  version = "unstable-2025-02-02";
+  version = "unstable-2024-04-02";
   pyproject = true;
 
   src = fetchFromGitHub {
