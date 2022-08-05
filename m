From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/os-specific/linux/bbswitch/default.nix
Date: Fri, 05 Aug 2022 13:31:32 +0000
Message-ID: <185257.patch.7879fcf9c23e@nixpkgs.nixlore.dev>
In-Reply-To: <185257@nixpkgs.nixlore.dev>
References: <185257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185257/commits/7879fcf9c23e7db80516126d90f3e6ecf3614fa9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7ee214f8e36e00b2122f5051299adf1b6dfec1ef)
---
 pkgs/os-specific/linux/bbswitch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/bbswitch/default.nix b/pkgs/os-specific/linux/bbswitch/default.nix
index a56ff80c5f13..886bf3e6fee8 100644
--- a/pkgs/os-specific/linux/bbswitch/default.nix
+++ b/pkgs/os-specific/linux/bbswitch/default.nix
@@ -13,6 +13,7 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "Bumblebee-Project";
     repo = "bbswitch";
+    # https://github.com/Bumblebee-Project/bbswitch/tree/develop
     rev = "23891174a80ea79c7720bcc7048a5c2bfcde5cd9";
     hash = "sha256-50v1Jxem5kaI1dHOKmgBbPLxI82QeYxiaRHhrHpWRzU=";
   };
