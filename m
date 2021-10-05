From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/79] nixos/containers-next: fix option doc wording
Date: Tue, 05 Oct 2021 19:47:16 +0000
Message-ID: <140669.patch.e6cc908d0674@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/e6cc908d0674013525bacfeb5879ca9bf67d1793
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Moritz Hedtke <Moritz.Hedtke@t-online.de>
---
 nixos/modules/virtualisation/containers-next/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
index 0fd27269df72..6e79d126c256 100644
--- a/nixos/modules/virtualisation/containers-next/default.nix
+++ b/nixos/modules/virtualisation/containers-next/default.nix
@@ -326,7 +326,7 @@ in {
 
                 <literal>dynamic</literal> checks whether the <filename>.nspawn</filename>-unit
                 has changed (apart from the init-script) and if that's the case, it will be
-                rebooted, otherwise a restart will happen.
+                restarted, otherwise a reload will happen.
               '';
             };
 
