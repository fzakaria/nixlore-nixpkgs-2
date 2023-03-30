From: "wzy" <32936898+Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] visidata: fix wrong command
Date: Thu, 30 Mar 2023 07:57:34 +0000
Message-ID: <223880.patch.521f42a6b57e@nixpkgs.nixlore.dev>
In-Reply-To: <223880@nixpkgs.nixlore.dev>
References: <223880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223880/commits/521f42a6b57e662fe81cdbeabb55c30f287fe0d5
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/visidata/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/visidata/default.nix b/pkgs/applications/misc/visidata/default.nix
index f79afff6bb90..8f189fd164e4 100644
--- a/pkgs/applications/misc/visidata/default.nix
+++ b/pkgs/applications/misc/visidata/default.nix
@@ -139,7 +139,7 @@ buildPythonApplication rec {
   };
 
   postInstall = ''
-    dev/zsh-completion.py
+    python dev/zsh-completion.py
     install -Dm644 _${pname} -t $out/share/zsh/site-functions
   '';
 
