From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] release-haskell.nix: test package that needs -fexternal-dynamic-refs
Date: Tue, 01 Mar 2022 14:36:27 +0000
Message-ID: <162374.patch.9afd54a50a35@nixpkgs.nixlore.dev>
In-Reply-To: <162374@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374/commits/9afd54a50a350f2374b66755b8be9dfcee27a588
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index ee44468125bf..b6de06806187 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -296,6 +296,7 @@ let
                 hello
                 lens
                 random
+                QuickCheck
               ;
             };
 
@@ -304,6 +305,7 @@ let
                 hello
                 lens
                 random
+                QuickCheck
               ;
             };
           };
