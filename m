From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <645664+p-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 25 Aug 2021 22:30:47 +0000
Message-ID: <135709.patch.1e7381a83b25@nixpkgs.nixlore.dev>
In-Reply-To: <135709@nixpkgs.nixlore.dev>
References: <135709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135709/commits/1e7381a83b252d09e7ed64988476f3f5a659d604
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sumner Evans <me@sumnerevans.com>
---
 nixos/modules/services/misc/airsonic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
index bf45a851d41a..490f6c5a5c06 100644
--- a/nixos/modules/services/misc/airsonic.nix
+++ b/nixos/modules/services/misc/airsonic.nix
@@ -85,9 +85,9 @@ in {
       jre = mkOption {
         type = types.package;
         default = pkgs.jre8;
-        defaultText = "pkgs.jre8";
+        defaultText = literalExample "pkgs.jre8";
         description = ''
-          jre package to use.
+          JRE package to use.
 
           Airsonic only supports Java 8, airsonic-advanced requires at least
           Java 11.
