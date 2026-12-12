From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clouddrive2: 1.2.1 -> 1.2.3
Date: Sat, 12 Dec 2026 23:14:24 +0000
Message-ID: <601586.patch.3973464e793d@nixpkgs.nixlore.dev>
In-Reply-To: <601586@nixpkgs.nixlore.dev>
References: <601586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601586/commits/3973464e793dba972aa09662ba03f719e7819081
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clouddrive2/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/clouddrive2/package.nix b/pkgs/by-name/cl/clouddrive2/package.nix
index 0c569ae09d80..aba1404e21a7 100644
--- a/pkgs/by-name/cl/clouddrive2/package.nix
+++ b/pkgs/by-name/cl/clouddrive2/package.nix
@@ -11,15 +11,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clouddrive2";
-  version = "1.2.1";
+  version = "1.2.3";
 
   src = fetchurl {
     url = "https://github.com/cloud-fs/cloud-fs.github.io/releases/download/v${finalAttrs.version}/clouddrive-2-${os}-${arch}-${finalAttrs.version}.tgz";
     hash =
       {
-        x86_64-linux = "sha256-SCjQMgpn9+Xzfca++bT2Z2z5ZUC7yz8XQcjrZn46L08=";
-        aarch64-linux = "sha256-CgVEZB0EJlgS0sznX7W97LdtiiOuwM3eyxV5z19eBWA=";
-        aarch64-darwin = "sha256-m50JpiPPXh9lc198gd7BHotDCNoa9xO5jLT9hMt0lB4=";
+        x86_64-linux = "sha256-ZYitrGaxbLqJuDkkN455TFv6LNR1/4bCY8y88FQOQ78=";
+        aarch64-linux = "sha256-P3ZD8+j5ECDn7Zp3KbFs90AiDVhg3r5GHYIFB/49yIQ=";
+        aarch64-darwin = "sha256-NGb4I3hkrJrsBhrnZSrGkgJikyUaf0fiLUVLEmhizE4=";
       }
       .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
   };
