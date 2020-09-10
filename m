From: "Jade" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use a link for mkForce docs
Date: Thu, 10 Sep 2020 03:09:26 +0000
Message-ID: <97622.patch.61e3acf682dc@nixpkgs.nixlore.dev>
In-Reply-To: <97622@nixpkgs.nixlore.dev>
References: <97622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97622/commits/61e3acf682dc70a55cc813fe10015e21712b9294
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/services/databases/postgresql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 2a572f9c5519..f582b0592774 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -77,7 +77,7 @@ in
           via the Unix socket, and md5 password authentication will be
           used for users connecting via TCP. Any added rules will be
           inserted above the default rules. If you'd like to replace the
-          default rules entirely, you can use `lib.mkForce` in your
+          default rules entirely, you can use <function>lib.mkForce</function> in your
           module.
         '';
       };
