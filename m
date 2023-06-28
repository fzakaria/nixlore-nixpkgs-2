From: "iliana etaoin" <iliana@buttslol.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] php.extensions.datadog_trace: correct license metadata
Date: Wed, 28 Jun 2023 03:44:29 +0000
Message-ID: <240257.patch.c711b865c904@nixpkgs.nixlore.dev>
In-Reply-To: <240257@nixpkgs.nixlore.dev>
References: <240257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240257/commits/c711b865c9042d1426fb4767f47a448aaaa6ebe7
X-GitHub-Login: iliana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DataDog/dd-trace-php/blob/0.82.0/LICENSE
---
 pkgs/development/php-packages/datadog_trace/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
index 8a9447525bba..5e00327af631 100644
--- a/pkgs/development/php-packages/datadog_trace/default.nix
+++ b/pkgs/development/php-packages/datadog_trace/default.nix
@@ -16,7 +16,7 @@ buildPecl rec {
   meta = with lib; {
     description = "Datadog Tracing PHP Client";
     homepage = "https://github.com/DataDog/dd-trace-php";
-    license = licenses.apsl20;
+    license = with licenses; [ asl20 /* or */ bsd3 ];
     maintainers = teams.php.members;
   };
 }
