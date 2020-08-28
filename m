From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/30] haskell-rfc5051: update to latest version to fix pandoc-citeproc
Date: Fri, 28 Aug 2020 19:40:14 +0000
Message-ID: <96560.patch.90adc4b99005@nixpkgs.nixlore.dev>
In-Reply-To: <96560@nixpkgs.nixlore.dev>
References: <96560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96560/commits/90adc4b99005afc0f236fcf3e85713e70891b067
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b63b2fa00f52..7bd25db08a32 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1435,6 +1435,7 @@ self: super: {
   pandoc-citeproc = self.pandoc-citeproc_0_17_0_2;
   pandoc-plot = self.pandoc-plot_0_9_2_0;
   pandoc-types = self.pandoc-types_1_21;
+  rfc5051 = self.rfc5051_0_2;
 
   # INSERT NEW OVERRIDES ABOVE THIS LINE
 
