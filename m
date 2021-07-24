From: "Benjamin Asbach" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] soapui: Review: Added comment to patch to describe what it patches
Date: Sat, 24 Jul 2021 05:24:15 +0000
Message-ID: <131307.patch.87357c6e7e15@nixpkgs.nixlore.dev>
In-Reply-To: <131307@nixpkgs.nixlore.dev>
References: <131307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131307/commits/87357c6e7e155e1ed71fd18e2799e055b5744442
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/soapui/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/soapui/default.nix b/pkgs/applications/networking/soapui/default.nix
index dbf25e3de03f..96d3de98d891 100644
--- a/pkgs/applications/networking/soapui/default.nix
+++ b/pkgs/applications/networking/soapui/default.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
   '';
 
   patches = [
+    # Adjust java path to point to derivation paths
     (writeText "soapui-${version}.patch" ''
       --- a/bin/soapui.sh
       +++ b/bin/soapui.sh
