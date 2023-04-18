From: "Mykhailo Nikiforov" <u@xaked.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.dracula: v2.0.0 -> v2.1.0
Date: Tue, 18 Apr 2023 19:12:55 +0000
Message-ID: <226910.patch.0628c3de9955@nixpkgs.nixlore.dev>
In-Reply-To: <226910@nixpkgs.nixlore.dev>
References: <226910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226910/commits/0628c3de9955d43684face33cbc37392d60a9a4e
X-GitHub-Login: palkx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 374d299be48a..73e994458ee4 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -198,12 +198,12 @@ in rec {
 
   dracula = mkTmuxPlugin rec {
     pluginName = "dracula";
-    version = "2.0.0";
+    version = "2.1.0";
     src = fetchFromGitHub {
       owner = "dracula";
       repo = "tmux";
       rev = "v${version}";
-      sha256 = "ILs+GMltb2AYNUecFMyQZ/AuETB0PCFF2InSnptVBos=";
+      sha256 = "89S8LHTx2gYWj+Ejws5f6YRQgoj0rYE7ITtGtZibl30=";
     };
     meta = with lib; {
       homepage = "https://draculatheme.com/tmux";
