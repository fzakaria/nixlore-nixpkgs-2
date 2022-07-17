From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] haskellPackages: fix eval, missing paren in configuration-common.nix
Date: Sun, 17 Jul 2022 09:02:15 +0000
Message-ID: <181822.patch.4030d94564bc@nixpkgs.nixlore.dev>
In-Reply-To: <181822@nixpkgs.nixlore.dev>
References: <181822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181822/commits/4030d94564bc4ce730095828ad4465330f490de7
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8762545aa48c..07762d793904 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2398,7 +2398,7 @@ self: super: {
     # Revision introduces bound base < 4.15
     revision = null;
     editedCabalFile = null;
-  };
+  });
 
   # https://github.com/kowainik/validation-selective/issues/64
   validation-selective = doJailbreak super.validation-selective;
