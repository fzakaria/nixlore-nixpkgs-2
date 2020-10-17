From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] haskell-skylighting: update override for the new version
Date: Sat, 17 Oct 2020 14:47:58 +0000
Message-ID: <100832.patch.83c743387fe9@nixpkgs.nixlore.dev>
In-Reply-To: <100832@nixpkgs.nixlore.dev>
References: <100832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100832/commits/83c743387fe9b9eba51d69998b64ddad871be72d
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5f8f4911acbc..6a448a028e18 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1460,7 +1460,7 @@ self: super: {
   cryptonite = doDistribute self.cryptonite_0_27;
 
   # We want the latest version of Pandoc.
-  skylighting = doDistribute super.skylighting_0_10_0_2;
+  skylighting = doDistribute super.skylighting_0_10_0_3;
   skylighting-core = doDistribute super.skylighting-core_0_10_0_2;
   hslua = doDistribute self.hslua_1_1_2;
   jira-wiki-markup = doDistribute self.jira-wiki-markup_1_3_2;
