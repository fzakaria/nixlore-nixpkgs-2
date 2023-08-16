From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.ddtrace: fix `pname`
Date: Wed, 16 Aug 2023 15:44:51 +0000
Message-ID: <249563.patch.9c0cf2eacf51@nixpkgs.nixlore.dev>
In-Reply-To: <249563@nixpkgs.nixlore.dev>
References: <249563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249563/commits/9c0cf2eacf51cb593f59234317e7084f73923549
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue has been introduced in https://github.com/NixOS/nixpkgs/pull/242166
---
 pkgs/development/php-packages/datadog_trace/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
index 98280a8dab31..618705ff9997 100644
--- a/pkgs/development/php-packages/datadog_trace/default.nix
+++ b/pkgs/development/php-packages/datadog_trace/default.nix
@@ -12,7 +12,7 @@
 }:
 
 buildPecl rec {
-  pname = "datadog_trace";
+  pname = "ddtrace";
   version = "0.89.0";
 
   src = fetchFromGitHub {
