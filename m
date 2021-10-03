From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rewritefs: add `unstable` prefix
Date: Sun, 03 Oct 2021 21:52:54 +0000
Message-ID: <140426.patch.f1f640684c2e@nixpkgs.nixlore.dev>
In-Reply-To: <140426@nixpkgs.nixlore.dev>
References: <140426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140426/commits/f1f640684c2e926d187e75f9910bbe04518b35b7
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rewritefs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rewritefs/default.nix b/pkgs/os-specific/linux/rewritefs/default.nix
index 1525fa8f0044..e78d5f2d164c 100644
--- a/pkgs/os-specific/linux/rewritefs/default.nix
+++ b/pkgs/os-specific/linux/rewritefs/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation {
   pname = "rewritefs";
-  version = "2021-10-03";
+  version = "unstable-2021-10-03";
 
   src = fetchFromGitHub {
     owner  = "sloonz";
