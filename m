From: "Kim Eik" <kim@heldig.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] added optional mdevctl
Date: Sun, 01 Oct 2023 11:46:49 +0000
Message-ID: <258379.patch.57e0c201d1b3@nixpkgs.nixlore.dev>
In-Reply-To: <258379@nixpkgs.nixlore.dev>
References: <258379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258379/commits/57e0c201d1b392825272697643c6758851449dcb
X-GitHub-Login: netbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvirt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 0c936e7f316c..35d6578b0dbe 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -56,6 +56,7 @@
 , parted ? null
 , systemd ? null
 , util-linux ? null
+, mdevctl ? null
 
   # Darwin
 , gmp
