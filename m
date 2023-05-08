From: "fetsorn" <fetsorn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/29] nixos/tpm2: fix typo
Date: Mon, 08 May 2023 18:25:52 +0000
Message-ID: <230753.patch.5e77899001ad@nixpkgs.nixlore.dev>
In-Reply-To: <230753@nixpkgs.nixlore.dev>
References: <230753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230753/commits/5e77899001adf6fe09f3cd762be63757a485a6cf
X-GitHub-Login: fetsorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"acess" -> "access"
---
 nixos/modules/security/tpm2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
index 5a023cec48ee..708c3a69d174 100644
--- a/nixos/modules/security/tpm2.nix
+++ b/nixos/modules/security/tpm2.nix
@@ -3,7 +3,7 @@ let
   cfg = config.security.tpm2;
 
   # This snippet is taken from tpm2-tss/dist/tpm-udev.rules, but modified to allow custom user/groups
-  # The idea is that the tssUser is allowed to acess the TPM and kernel TPM resource manager, while
+  # The idea is that the tssUser is allowed to access the TPM and kernel TPM resource manager, while
   # the tssGroup is only allowed to access the kernel resource manager
   # Therefore, if either of the two are null, the respective part isn't generated
   udevRules = tssUser: tssGroup: ''
