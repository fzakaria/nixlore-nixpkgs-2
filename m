From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemdStage1: Fix building with 250
Date: Tue, 05 Apr 2022 06:54:18 +0000
Message-ID: <167289.patch.8318d8b0328e@nixpkgs.nixlore.dev>
In-Reply-To: <167289@nixpkgs.nixlore.dev>
References: <167289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167289/commits/8318d8b0328ec7d5802c460ce251de1650296e19
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index debefb2bc85f..83015e1c6334 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23381,7 +23381,6 @@ with pkgs;
     withCryptsetup = true;
     withFido2 = true;
     withTpm2Tss = true;
-    inherit libfido2 p11-kit;
   };
   systemdStage1Network = systemdStage1.override {
     pname = "systemd-stage-1-network";
