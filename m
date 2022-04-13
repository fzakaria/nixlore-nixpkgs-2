From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/shellhub-agent: reformat code using nixpkgs-fmt
Date: Wed, 13 Apr 2022 19:00:45 +0000
Message-ID: <168518.patch.249271086098@nixpkgs.nixlore.dev>
In-Reply-To: <168518@nixpkgs.nixlore.dev>
References: <168518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168518/commits/249271086098c39cd890946f039c4c5427e77a38
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
(cherry picked from commit 6175188591f13d8bbcfab928acb5958b0504f59d)
---
 nixos/modules/services/networking/shellhub-agent.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
index a45ef148544f..c7f3f9184c4f 100644
--- a/nixos/modules/services/networking/shellhub-agent.nix
+++ b/nixos/modules/services/networking/shellhub-agent.nix
@@ -1,10 +1,11 @@
 { config, lib, pkgs, ... }:
 
 with lib;
+
 let
   cfg = config.services.shellhub-agent;
-in {
-
+in
+{
   ###### interface
 
   options = {
@@ -89,3 +90,4 @@ in {
     environment.systemPackages = [ cfg.package ];
   };
 }
+
