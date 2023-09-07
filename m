From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] nixos/sudo: Add myself as maintainer
Date: Thu, 07 Sep 2023 15:36:42 +0000
Message-ID: <253876.patch.d8d0b8019ff3@nixpkgs.nixlore.dev>
In-Reply-To: <253876@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876/commits/d8d0b8019ff3db7d06e7654c65f8ec41b3a7b535
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/sudo.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index f74ccd7ecdc0..4bdbe9671e6d 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
@@ -291,4 +291,6 @@ in
 
   };
 
+  meta.maintainers = [ lib.maintainers.nicoo ];
+
 }
