From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vault: buildFlagsArray -> tags
Date: Fri, 06 Aug 2021 01:02:59 +0000
Message-ID: <132842.patch.baf7840cce54@nixpkgs.nixlore.dev>
In-Reply-To: <132842@nixpkgs.nixlore.dev>
References: <132842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132842/commits/baf7840cce545af2a599d4994f6f166eedfc6ed0
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/vault/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/vault/default.nix b/pkgs/tools/security/vault/default.nix
index e5b8b370ff33..346141ca8925 100644
--- a/pkgs/tools/security/vault/default.nix
+++ b/pkgs/tools/security/vault/default.nix
@@ -21,7 +21,7 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles makeWrapper ];
 
-  buildFlagsArray = [ "-tags=vault" ];
+  tags = [ "vault" ];
 
   ldflags = [
     "-s" "-w"
