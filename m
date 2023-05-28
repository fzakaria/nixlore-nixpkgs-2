From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netdata: add changelog to meta
Date: Sun, 28 May 2023 14:36:44 +0000
Message-ID: <234633.patch.b8b0e887c2d2@nixpkgs.nixlore.dev>
In-Reply-To: <234633@nixpkgs.nixlore.dev>
References: <234633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234633/commits/b8b0e887c2d2eb888300661fd355e3c66877ec3d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86c8d96f774c02c2c8dabc49a3584417cb825fc7)
---
 pkgs/tools/system/netdata/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 896dac3137e4..115d37106e06 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -121,6 +121,7 @@ stdenv.mkDerivation rec {
     broken = stdenv.isDarwin || stdenv.buildPlatform != stdenv.hostPlatform;
     description = "Real-time performance monitoring tool";
     homepage = "https://www.netdata.cloud/";
+    changelog = "https://github.com/netdata/netdata/releases/tag/v${version}";
     license = licenses.gpl3Plus;
     platforms = platforms.unix;
     maintainers = with maintainers; [ raitobezarius ];
