From: "SharzyL" <me@sharzy.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quartus-prime-lite: add missing libxcrypt dep
Date: Sat, 19 Nov 2022 03:21:05 +0000
Message-ID: <201848.patch.5e62f7837545@nixpkgs.nixlore.dev>
In-Reply-To: <201848@nixpkgs.nixlore.dev>
References: <201848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201848/commits/5e62f783754572cabe85a8660d73f9b491cdde40
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/quartus-prime/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
index d8e57fdb508f..802339cc50be 100644
--- a/pkgs/applications/editors/quartus-prime/default.nix
+++ b/pkgs/applications/editors/quartus-prime/default.nix
@@ -22,6 +22,7 @@ in buildFHSUserEnv rec {
     xorg.libICE
     xorg.libSM
     zlib
+    libxcrypt
     # qsys requirements
     xorg.libXtst
     xorg.libXi
