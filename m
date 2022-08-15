From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] nixos/nix-daemon: replace <uri> with <literal>
Date: Mon, 15 Aug 2022 05:52:07 +0000
Message-ID: <186754.patch.61c0e38e9fa1@nixpkgs.nixlore.dev>
In-Reply-To: <186754@nixpkgs.nixlore.dev>
References: <186754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186754/commits/61c0e38e9fa1f75a0b64e72baf2522812d72e59c
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this could've been a link as well, but <uri> did not render as a link in
the html manual.
---
 nixos/modules/services/misc/nix-daemon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index d299c4a0a8f1..a218b0048977 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -568,7 +568,7 @@ in
                 then Nix will use a binary from a binary cache if and only
                 if it is signed by <emphasis>any</emphasis> of the keys
                 listed here. By default, only the key for
-                <uri>cache.nixos.org</uri> is included.
+                <literal>cache.nixos.org</literal> is included.
               '';
             };
 
