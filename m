From: "Robert Vollmert" <rob@vllmrt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages: skip tests for hasql-dynamic-statements
Date: Mon, 11 Jul 2022 13:51:06 +0000
Message-ID: <181110.patch.6d56dad471fb@nixpkgs.nixlore.dev>
In-Reply-To: <181110@nixpkgs.nixlore.dev>
References: <181110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181110/commits/6d56dad471fbafb01bf39d2498760dcdcfa1d03e
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 166989f3d3d8..4bce4e93961a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1300,6 +1300,7 @@ self: super: {
 
   # Test suite requires running a database server. Testing is done upstream.
   hasql = dontCheck super.hasql;
+  hasql-dynamic-statements = dontCheck super.hasql-dynamic-statements;
   hasql-interpolate = dontCheck super.hasql-interpolate;
   hasql-notifications = dontCheck super.hasql-notifications;
   hasql-pool = dontCheck super.hasql-pool;
