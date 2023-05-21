From: =?utf-8?q?David_S=C3=A1nchez?= <davidslt+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chore: bump to 1.57.2
Date: Sun, 21 May 2023 00:11:11 +0000
Message-ID: <233115.patch.98c9f975ce09@nixpkgs.nixlore.dev>
In-Reply-To: <233115@nixpkgs.nixlore.dev>
References: <233115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233115/commits/98c9f975ce092a6241397df5a2805399f504eb4a
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/infrastructure-agent/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/infrastructure-agent/default.nix b/pkgs/servers/monitoring/infrastructure-agent/default.nix
index 8824c5825597..afe5eac3ba25 100644
--- a/pkgs/servers/monitoring/infrastructure-agent/default.nix
+++ b/pkgs/servers/monitoring/infrastructure-agent/default.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule rec {
   pname = "infrastructure-agent";
-  version = "1.53.0";
+  version = "1.57.2";
 
   src = fetchFromGitHub {
     owner = "newrelic";
     repo = "infrastructure-agent";
     rev = version;
-    hash = "sha256-N6WxuBwUpF0M5drif1SKNFyd6cSPa8ldKuWA6aNYATE=";
+    hash = "sha256-74aBFGBrrEiqAVG3kVYLOz3P4VTCw4G3vV/iBucFPYs=";
   };
 
-  vendorHash = "sha256-dYpja3HWjnczV0CsaN7LBnT4oAnmtBY4h+cnHXWaoG4=";
+  vendorHash = "sha256-0WLL15CXRi/flp4EV3Qt0wO1VaUmAokzsChpiqjs+YQ=";
 
   ldflags = [
     "-s"
