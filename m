From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] haskellPackages.servant-*: remove doJailbreak
Date: Sun, 20 Nov 2022 08:35:05 +0000
Message-ID: <202022.patch.a2b2b3c3728b@nixpkgs.nixlore.dev>
In-Reply-To: <202022@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022/commits/a2b2b3c3728b0df780a9b356f89ccbc16ccfe924
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.2.x.nix      | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
index 40fb12cde9a6..9f7e19b038de 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
@@ -122,18 +122,6 @@ self: super: {
   # https://mail.haskell.org/pipermail/haskell-cafe/2022-October/135613.html
   language-javascript_0_7_0_0 = dontCheck super.language-javascript_0_7_0_0;
 
-  # 2022-09-02: Too strict bounds on lens
-  # https://github.com/haskell-servant/servant/pull/1607/files
-  servant-docs = doJailbreak super.servant-docs;
-  servant-foreign = doJailbreak super.servant-foreign;
-  servant-auth = doJailbreak super.servant-auth;
-  servant-auth-docs = doJailbreak super.servant-auth-docs;
-  servant-auth-server = doJailbreak super.servant-auth-server;
-  servant-auth-swagger = doJailbreak super.servant-auth-swagger;
-  # 2022-09-02: Too strict bounds on lens
-  # https://github.com/haskell-servant/servant-multipart/pull/64
-  servant-multipart = doJailbreak super.servant-multipart;
-
   shelly = doJailbreak super.shelly;
   splitmix = doJailbreak super.splitmix;
   tasty-hspec = doJailbreak super.tasty-hspec;
