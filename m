From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ncdns: Spell "postUnpack" correctly
Date: Wed, 24 May 2023 17:14:19 +0000
Message-ID: <233854.patch.45f6e87822b2@nixpkgs.nixlore.dev>
In-Reply-To: <233854@nixpkgs.nixlore.dev>
References: <233854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233854/commits/45f6e87822b22a7cc42caca036002151b9b04baa
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/ncdns/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/dns/ncdns/default.nix b/pkgs/servers/dns/ncdns/default.nix
index 6461467774de..5af71a9a4136 100644
--- a/pkgs/servers/dns/ncdns/default.nix
+++ b/pkgs/servers/dns/ncdns/default.nix
@@ -73,7 +73,7 @@ buildGoModule {
     chmod -R u+w -- "$sourceRoot"
     cd $sourceRoot
 
-    runHook postUpack
+    runHook postUnpack
   '';
 
   # Same as above: can't use `patches` because that would
