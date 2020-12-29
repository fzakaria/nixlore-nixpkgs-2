From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] haskellPackages.Agda: update comment to be able to track upstream
Date: Tue, 29 Dec 2020 02:53:07 +0000
Message-ID: <107858.patch.afcafd470b30@nixpkgs.nixlore.dev>
In-Reply-To: <107858@nixpkgs.nixlore.dev>
References: <107858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107858/commits/afcafd470b309ec2d8ae69df3a4602ba771ff0e7
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
index 736f1a59d6fc..0ec47558bec1 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
@@ -100,6 +100,7 @@ self: super: {
   stylish-haskell = doJailbreak super.stylish-haskell;
 
   # Agda 2.6.1.2 only declares a transformers dependency for ghc < 8.10.3.
+  # https://github.com/agda/agda/issues/5109
   Agda = appendPatch super.Agda (pkgs.fetchpatch {
     url = "https://github.com/agda/agda/commit/76278c23d447b49f59fac581ca4ac605792aabbc.patch";
     sha256 = "1g34g8a09j73h89pk4cdmri0nb0qg664hkff45amcr9kyz14a9f3";
