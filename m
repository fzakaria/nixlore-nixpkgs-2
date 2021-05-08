From: "J. Neto" <jnetod@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unfs3: mark as broken
Date: Sat, 08 May 2021 18:54:47 +0000
Message-ID: <122228.patch.11d5ce4d73a5@nixpkgs.nixlore.dev>
In-Reply-To: <122228@nixpkgs.nixlore.dev>
References: <122228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122228/commits/11d5ce4d73a5cfc5b3c3e8e5d3bab973b1bd701e
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/unfs3/unfs3/issues/13
---
 pkgs/servers/unfs3/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/unfs3/default.nix b/pkgs/servers/unfs3/default.nix
index 257bb21b42bc..4e1e25f19e8d 100644
--- a/pkgs/servers/unfs3/default.nix
+++ b/pkgs/servers/unfs3/default.nix
@@ -29,5 +29,8 @@ stdenv.mkDerivation rec {
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
     maintainers = [ ];
+
+    # https://github.com/unfs3/unfs3/issues/13
+    broken = true;
   };
 }
