From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] yabai: chore remove unused input
Date: Tue, 26 Sep 2023 21:33:02 +0000
Message-ID: <257507.patch.836ea5bc5188@nixpkgs.nixlore.dev>
In-Reply-To: <257507@nixpkgs.nixlore.dev>
References: <257507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257507/commits/836ea5bc5188ad614c19bc394c2b853b2b1c63d6
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 87456a91ccb4a241f58033004cc7807387bf4be2)
---
 pkgs/os-specific/darwin/yabai/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index 340be74972b7..cfa493daf67f 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -3,7 +3,6 @@
 , stdenvNoCC
 , fetchFromGitHub
 , fetchzip
-, writeShellScript
 , installShellFiles
 , testers
 , yabai
