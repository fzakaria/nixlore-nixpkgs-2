From: "Ian McFarlane" <i.mcfarlane2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] emptty: add the-argus as maintainer to module
Date: Sun, 02 Apr 2023 15:57:02 +0000
Message-ID: <224378.patch.e2fcb451667b@nixpkgs.nixlore.dev>
In-Reply-To: <224378@nixpkgs.nixlore.dev>
References: <224378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224378/commits/e2fcb451667b860e931d7edfdc39173310be4c52
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/emptty.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/display-managers/emptty.nix b/nixos/modules/services/display-managers/emptty.nix
index 0f4a1c05c281..3cc0f4629c34 100644
--- a/nixos/modules/services/display-managers/emptty.nix
+++ b/nixos/modules/services/display-managers/emptty.nix
@@ -384,4 +384,6 @@ in
         };
       };
     };
+
+  meta.maintainers = with lib.maintainers; [ the-argus ];
 }
