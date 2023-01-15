From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modules.openssh: provide default settings
Date: Sun, 15 Jan 2023 23:13:44 +0000
Message-ID: <210998.patch.293de575cbd6@nixpkgs.nixlore.dev>
In-Reply-To: <210998@nixpkgs.nixlore.dev>
References: <210998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210998/commits/293de575cbd6d0ff95fa52f9ff45ddfddcbc519c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 else evaluation fails
---
 nixos/modules/services/networking/ssh/sshd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 2af585c4bab4..f2b8d12ccc94 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -347,6 +347,7 @@ in
 
       settings = mkOption {
         description = lib.mdDoc "Configuration for `sshd_config(5)`.";
+        default = { };
         example = literalExpression ''{
           UseDns = true;
           PasswordAuthentication = false;
