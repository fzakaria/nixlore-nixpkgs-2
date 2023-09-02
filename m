From: =?utf-8?q?Lo=C3=AFs_Postula?= <lois@postu.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/tools/security/vault-ssh-helper/default.nix
Date: Sat, 02 Sep 2023 16:46:45 +0000
Message-ID: <252973.patch.14de498e5ef4@nixpkgs.nixlore.dev>
In-Reply-To: <252973@nixpkgs.nixlore.dev>
References: <252973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252973/commits/14de498e5ef445f3a56520b3b3cba02dbfbfb260
X-GitHub-Login: loispostula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Emily <git@emilylange.de>
---
 pkgs/tools/security/vault-ssh-helper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/vault-ssh-helper/default.nix b/pkgs/tools/security/vault-ssh-helper/default.nix
index 7e5d3dee75ac0..dd1287093b10a 100644
--- a/pkgs/tools/security/vault-ssh-helper/default.nix
+++ b/pkgs/tools/security/vault-ssh-helper/default.nix
@@ -39,7 +39,7 @@ buildGoModule rec {
   passthru.tests = { inherit (nixosTests) vault-ssh-helper; };
 
   meta = with lib; {
-    description = "Vault SSH Agent is used to enable one time keys and passwords ";
+    description = "SSH agent to use one time keys and passwords with HashiCorp Vault";
     homepage = "https://github.com/hashicorp/vault-ssh-helper";
     license = licenses.mpl20;
     changelog = "https://github.com/hashicorp/vault-ssh-helper/blob/v${version}/CHANGELOG.md";
