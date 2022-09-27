From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] lib/tests/maintainers.nix: remove unused binding
Date: Tue, 27 Sep 2022 02:23:54 +0000
Message-ID: <193132.patch.f9f6872960dd@nixpkgs.nixlore.dev>
In-Reply-To: <193132@nixpkgs.nixlore.dev>
References: <193132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193132/commits/f9f6872960dd9d4476f855d23d51a87beeb6e625
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/maintainers.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/tests/maintainers.nix b/lib/tests/maintainers.nix
index 935d256d218d..8a9a2b26efaf 100644
--- a/lib/tests/maintainers.nix
+++ b/lib/tests/maintainers.nix
@@ -6,7 +6,6 @@
 }:
 
 let
-  inherit (lib) types;
   checkMaintainer = handle: uncheckedAttrs:
   let
       prefix = [ "lib" "maintainers" handle ];
