From: "Laurens M" <118958751+basedtheorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhk-agent: 2.1.2 -> 3.0.0
Date: Thu, 13 Jul 2023 10:14:40 +0000
Message-ID: <243240.patch.b412ff87116b@nixpkgs.nixlore.dev>
In-Reply-To: <243240@nixpkgs.nixlore.dev>
References: <243240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243240/commits/b412ff87116b930e54da8cac218282d73c1fd309
X-GitHub-Login: need-4-sleep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Release notes](https://github.com/UltimateHackingKeyboard/agent/releases/tag/v3.0.0)
---
 pkgs/os-specific/linux/uhk-agent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/uhk-agent/default.nix b/pkgs/os-specific/linux/uhk-agent/default.nix
index f75d8578833c..74c4972f85f5 100644
--- a/pkgs/os-specific/linux/uhk-agent/default.nix
+++ b/pkgs/os-specific/linux/uhk-agent/default.nix
@@ -1,11 +1,11 @@
 { appimageTools, lib, fetchurl }:
 let
   pname = "uhk-agent";
-  version = "2.1.2";
+  version = "3.0.0";
   src = fetchurl {
     url = "https://github.com/UltimateHackingKeyboard/agent/releases/download/v${version}/UHK.Agent-${version}-linux-x86_64.AppImage";
     name = "${pname}-${version}.AppImage";
-    sha256 = "sha256-G/UT1ec7rWl8xONZnT+dpHAFOQh6/s0Vq7MTqAcmJSA=";
+    sha256 = "sha256-oRdV2pbUlXHqBED51ThLdS4kyLuSAXxFmeSLoCbCGUI=";
   };
 
   appimageContents = appimageTools.extract {
