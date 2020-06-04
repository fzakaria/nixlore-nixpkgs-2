From: "Anton-Latukha" <anton.latukha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] hnix: rm `doJailbreak`
Date: Thu, 04 Jun 2020 05:17:11 +0000
Message-ID: <89456.patch.c93c0367121d@nixpkgs.nixlore.dev>
In-Reply-To: <89456@nixpkgs.nixlore.dev>
References: <89456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89456/commits/c93c0367121dd5077d2824e3bc7d7b9e62c3529a
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

M  pkgs/development/haskell-modules/configuration-common.nix
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3b2e98631dc3..efd8fc713d71 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -215,7 +215,7 @@ self: super: {
 
   # 2020-06-05: HACK: does not passes own build suite - `dontCheck`
   hnix = generateOptparseApplicativeCompletion "hnix" (
-    dontCheck (doJailbreak super.hnix)
+    dontCheck super.hnix
     );
 
   # Fails for non-obvious reasons while attempting to use doctest.
