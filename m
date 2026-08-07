From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] dovecot_exporter: fix version date
Date: Fri, 07 Aug 2026 01:27:23 +0000
Message-ID: <550063.patch.2ca86a6e5cbb@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/2ca86a6e5cbb0e433920901f1575451c43d1c25e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kumina/dovecot_exporter/commit/7ef79118ba619ff078594837377189477a4d059f was made at 2019-07-09
---
 pkgs/by-name/do/dovecot_exporter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dovecot_exporter/package.nix b/pkgs/by-name/do/dovecot_exporter/package.nix
index 87212c031385..27b26771eebb 100644
--- a/pkgs/by-name/do/dovecot_exporter/package.nix
+++ b/pkgs/by-name/do/dovecot_exporter/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "dovecot_exporter";
-  version = "0.1.3-unstable-2019-07-19";
+  version = "0.1.3-unstable-2019-07-09";
 
   src = fetchFromGitHub {
     owner = "kumina";
