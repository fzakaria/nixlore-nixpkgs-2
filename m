From: "Daniel Fitzpatrick" <crinklywrappr@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] use `buildGoModule`
Date: Fri, 26 Aug 2022 04:14:40 +0000
Message-ID: <188351.patch.3ac596354ea8@nixpkgs.nixlore.dev>
In-Reply-To: <188351@nixpkgs.nixlore.dev>
References: <188351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188351/commits/3ac596354ea87dd7f9d0a4ef40fbef92f99df73a
X-GitHub-Login: crinklywrappr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tdfgo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/tdfgo/default.nix b/pkgs/tools/misc/tdfgo/default.nix
index 029bb7565953..b575085916f6 100644
--- a/pkgs/tools/misc/tdfgo/default.nix
+++ b/pkgs/tools/misc/tdfgo/default.nix
@@ -1,6 +1,6 @@
-{ lib, buildGo118Module, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
-buildGo118Module rec {
+buildGoModule rec {
   pname = "tdfgo";
   version = "unstable-2022-08-25";
 
