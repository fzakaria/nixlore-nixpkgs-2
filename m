From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netdata-go-plugins: use default buildGoModule
Date: Sun, 05 Mar 2023 20:43:32 +0000
Message-ID: <219741.patch.e692221d561d@nixpkgs.nixlore.dev>
In-Reply-To: <219741@nixpkgs.nixlore.dev>
References: <219741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219741/commits/e692221d561def64d82e33394d695010b6462b6f
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

netdata-go-plugins >=0.51.1 supports Go 1.20
https://github.com/netdata/go.d.plugin/commit/be7abea20e49067b1042ed312d304e6cdb88cae1
---
 pkgs/tools/system/netdata/go.d.plugin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/netdata/go.d.plugin.nix b/pkgs/tools/system/netdata/go.d.plugin.nix
index 8118a480f3d2..dd3b52eca66e 100644
--- a/pkgs/tools/system/netdata/go.d.plugin.nix
+++ b/pkgs/tools/system/netdata/go.d.plugin.nix
@@ -1,5 +1,5 @@
-{ lib, fetchFromGitHub, buildGo119Module }:
-buildGo119Module rec {
+{ lib, fetchFromGitHub, buildGoModule }:
+buildGoModule rec {
   pname = "netdata-go-plugins";
   version = "0.51.2";
 
