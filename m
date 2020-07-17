From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] profiles/base: adding ifenslave
Date: Fri, 17 Jul 2020 13:29:28 +0000
Message-ID: <93346.patch.7c094e07e92c@nixpkgs.nixlore.dev>
In-Reply-To: <93346@nixpkgs.nixlore.dev>
References: <93346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93346/commits/7c094e07e92c7a8853227c9e69a0dbad1e6e5c70
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/base.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
index 2a2fe119d30c..9cbfe367be48 100644
--- a/nixos/modules/profiles/base.nix
+++ b/nixos/modules/profiles/base.nix
@@ -28,6 +28,7 @@
     pkgs.sshfs-fuse
     pkgs.socat
     pkgs.screen
+    pkgs.ifenslave
 
     # Hardware-related tools.
     pkgs.sdparm
