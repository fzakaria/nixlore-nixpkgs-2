From: "Siva Mahadevan" <me@svmhdvn.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update configuration-common.nix
Date: Wed, 24 Jun 2020 16:51:38 +0000
Message-ID: <91420.patch.c518e30b00ba@nixpkgs.nixlore.dev>
In-Reply-To: <91420@nixpkgs.nixlore.dev>
References: <91420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91420/commits/c518e30b00baf32b50fa578ee16b39e9fb19b491
X-GitHub-Login: svmhdvn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 08020c5ccbc8..809e1076effa 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1503,5 +1503,9 @@ self: super: {
   # 2020-06-24: Tests are broken in hackage distribution.
   # See: https://github.com/kowainik/stan/issues/316
   stan = dontCheck super.stan;
+  
+  # 2020-06-24: Tests are broken in hackage distribution.
+  # See: https://github.com/robstewart57/rdf4h/issues/39
+  rdf4h = dontCheck super.rdf4h;
 
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
