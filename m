From: "Spiker985" <7829451+Spiker985@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update to version 1.107.1
Date: Thu, 20 Jul 2023 20:32:21 +0000
Message-ID: <244568.patch.dea2c57a16eb@nixpkgs.nixlore.dev>
In-Reply-To: <244568@nixpkgs.nixlore.dev>
References: <244568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244568/commits/dea2c57a16eb33c6118387c34cbf3505c41e71fe
X-GitHub-Login: Spiker985
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully a version bump is all that is required, as no external dependencies should have updated
---
 pkgs/applications/editors/pulsar/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
index 85b28061e45d..e75f7a13db52 100644
--- a/pkgs/applications/editors/pulsar/default.nix
+++ b/pkgs/applications/editors/pulsar/default.nix
@@ -23,7 +23,7 @@
 
 let
   pname = "pulsar";
-  version = "1.104.0";
+  version = "1.107.1";
 
   sourcesPath = {
     x86_64-linux.tarname = "Linux.${pname}-${version}.tar.gz";
