From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] flashbench: mark version as unstable
Date: Fri, 12 Feb 2021 12:27:31 +0000
Message-ID: <112897.patch.363581bc7f03@nixpkgs.nixlore.dev>
In-Reply-To: <112897@nixpkgs.nixlore.dev>
References: <112897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112897/commits/363581bc7f03d5bacfb974fac440d30a4b768f58
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/flashbench/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/flashbench/default.nix b/pkgs/os-specific/linux/flashbench/default.nix
index 27b1b397c123..2bba8914c278 100644
--- a/pkgs/os-specific/linux/flashbench/default.nix
+++ b/pkgs/os-specific/linux/flashbench/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation {
   pname = "flashbench";
-  version = "2020-01-23";
+  version = "unstable-2020-01-23";
 
   src = fetchFromGitHub {
     owner = "bradfa";
