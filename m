From: "Justus K" <justus.k@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] use ShellSession instead of nix
Date: Wed, 02 Dec 2020 19:31:58 +0000
Message-ID: <105725.patch.e02342fa5d2d@nixpkgs.nixlore.dev>
In-Reply-To: <105725@nixpkgs.nixlore.dev>
References: <105725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105725/commits/e02342fa5d2d1176d37b954ae0f9346e0bb720f9
X-GitHub-Login: Stupremee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/packages/urxvt.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/packages/urxvt.section.md b/doc/builders/packages/urxvt.section.md
index 1ee7b6e4504c..2d1196d92278 100644
--- a/doc/builders/packages/urxvt.section.md
+++ b/doc/builders/packages/urxvt.section.md
@@ -28,7 +28,7 @@ rxvt-unicode.override {
 
 To get a list of all the plugins available, open the Nix REPL and run
 
-```nix
+```ShellSession
 $ nix repl
 :l <nixpkgs>
 map (p: p.name) pkgs.rxvt-unicode.plugins
