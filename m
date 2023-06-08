From: "Joe Williams" <joey8williams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update default.nix
Date: Thu, 08 Jun 2023 13:37:33 +0000
Message-ID: <236654.patch.3f852a8eeab5@nixpkgs.nixlore.dev>
In-Reply-To: <236654@nixpkgs.nixlore.dev>
References: <236654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236654/commits/3f852a8eeab50bec4fe306be22c294550127ca13
X-GitHub-Login: jowi-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bun.sh/

`0.6.7` is out for bun. This package is a bit dated. I would like to update it so its usable for people who want to work with or contribute to bun
---
 pkgs/development/web/bun/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
index 55b5f0dda210..fc7b891963fb 100644
--- a/pkgs/development/web/bun/default.nix
+++ b/pkgs/development/web/bun/default.nix
@@ -12,7 +12,7 @@
 }:
 
 stdenvNoCC.mkDerivation rec {
-  version = "0.2.2";
+  version = "0.6.7";
   pname = "bun";
 
   src = passthru.sources.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
