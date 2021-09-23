From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pantheon.switchboard-plug-mouse-touchpad: remove fetchpatch from input
Date: Thu, 23 Sep 2021 13:38:29 +0000
Message-ID: <139163.patch.cc8875421b92@nixpkgs.nixlore.dev>
In-Reply-To: <139163@nixpkgs.nixlore.dev>
References: <139163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139163/commits/cc8875421b922e8f50cebe6b03e8eb4ddae59739
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pantheon/apps/switchboard-plugs/mouse-touchpad/default.nix   | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/mouse-touchpad/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/mouse-touchpad/default.nix
index dda4fa8a3a20..0368314e7b4f 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/mouse-touchpad/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/mouse-touchpad/default.nix
@@ -1,6 +1,5 @@
 { lib, stdenv
 , fetchFromGitHub
-, fetchpatch
 , nix-update-script
 , substituteAll
 , pantheon
