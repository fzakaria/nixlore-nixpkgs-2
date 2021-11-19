From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] haskell-modules: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:46 +0000
Message-ID: <146601.patch.5de227aab2d4@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/5de227aab2d49685b68da87edc71bd2f285d3f39
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/development/haskell-modules/hoogle-local-wrapper.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/hoogle-local-wrapper.sh b/pkgs/development/haskell-modules/hoogle-local-wrapper.sh
index e5b63669ae73..502e429471ca 100644
--- a/pkgs/development/haskell-modules/hoogle-local-wrapper.sh
+++ b/pkgs/development/haskell-modules/hoogle-local-wrapper.sh
@@ -1,4 +1,5 @@
 #! @shell@
+# shellcheck shell=bash
 
 COMMAND=$1
 shift
