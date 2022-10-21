From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault-medusa: Add myself as maintainer
Date: Fri, 21 Oct 2022 11:14:56 +0000
Message-ID: <197061.patch.c50f51e7018f@nixpkgs.nixlore.dev>
In-Reply-To: <197061@nixpkgs.nixlore.dev>
References: <197061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197061/commits/c50f51e7018fed26440a508262651d5bde54c137
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9eb6f65782a4165badc4c217d53a5cbe76c37a72)
---
 pkgs/tools/security/vault-medusa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/vault-medusa/default.nix b/pkgs/tools/security/vault-medusa/default.nix
index 552fa90a4c14..f248890ad03b 100644
--- a/pkgs/tools/security/vault-medusa/default.nix
+++ b/pkgs/tools/security/vault-medusa/default.nix
@@ -17,6 +17,6 @@ buildGoModule rec {
     description = "A cli tool for importing and exporting Hashicorp Vault secrets";
     homepage = "https://github.com/jonasvinther/medusa";
     license = licenses.mit;
-    maintainers = with maintainers; [ "bpaulin" ];
+    maintainers = with maintainers; [ onny ];
   };
 }
