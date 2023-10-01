From: "Kim Eik" <kim@heldig.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update default.nix
Date: Sun, 01 Oct 2023 11:46:48 +0000
Message-ID: <258379.patch.784d60ef66da@nixpkgs.nixlore.dev>
In-Reply-To: <258379@nixpkgs.nixlore.dev>
References: <258379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258379/commits/784d60ef66dadbf34e5c0864388a730c88a97dd1
X-GitHub-Login: netbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding mdevctl to path of libvirt
---
 pkgs/development/libraries/libvirt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 658a24b8d814..0c936e7f316c 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -95,6 +95,7 @@ let
     openssh
     pmutils
     systemd
+    mdevctl
   ] ++ lib.optionals enableIscsi [
     libiscsi
     openiscsi
