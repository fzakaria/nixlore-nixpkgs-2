From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] pantheon.switchboard-plug-keyboard: remove fetchpatch from input
Date: Thu, 23 Sep 2021 13:38:27 +0000
Message-ID: <139163.patch.fa24e51b7230@nixpkgs.nixlore.dev>
In-Reply-To: <139163@nixpkgs.nixlore.dev>
References: <139163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139163/commits/fa24e51b723072180c3c9bb7a8c0af42286401fe
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pantheon/apps/switchboard-plugs/keyboard/default.nix         | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/keyboard/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/keyboard/default.nix
index 26476d4fe0a6..c3860ba22789 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/keyboard/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/keyboard/default.nix
@@ -2,7 +2,6 @@
 , fetchFromGitHub
 , nix-update-script
 , pantheon
-, fetchpatch
 , substituteAll
 , meson
 , ninja
