From: "Maurice Zhou" <yuchen@apvc.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmux: add note for tmux-direct in module option
Date: Sun, 16 Apr 2023 22:07:04 +0000
Message-ID: <226537.patch.6242bcab5e3d@nixpkgs.nixlore.dev>
In-Reply-To: <226537@nixpkgs.nixlore.dev>
References: <226537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226537/commits/6242bcab5e3d58436dc9ee391ed02f7dc41bec98
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Maurice Zhou <yuchen@apvc.uk>
---
 nixos/modules/programs/tmux.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/tmux.nix b/nixos/modules/programs/tmux.nix
index 4fb9175fb8d2..58c9cbc3ed00 100644
--- a/nixos/modules/programs/tmux.nix
+++ b/nixos/modules/programs/tmux.nix
@@ -160,7 +160,10 @@ in {
         default = defaultTerminal;
         example = "screen-256color";
         type = types.str;
-        description = lib.mdDoc "Set the $TERM variable.";
+        description = lib.mdDoc ''
+          Set the $TERM variable. Use tmux-direct if italics or 24bit true color
+          support is needed.
+        '';
       };
 
       secureSocket = mkOption {
