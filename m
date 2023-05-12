From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-repart: add myself as maintainer
Date: Fri, 12 May 2023 16:56:40 +0000
Message-ID: <231504.patch.1bd62f43eb66@nixpkgs.nixlore.dev>
In-Reply-To: <231504@nixpkgs.nixlore.dev>
References: <231504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231504/commits/1bd62f43eb66cff8fcbb540e91386cb34703affb
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/repart.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/repart.nix b/nixos/modules/system/boot/systemd/repart.nix
index 1f176252dc1e..251c7e236123 100644
--- a/nixos/modules/system/boot/systemd/repart.nix
+++ b/nixos/modules/system/boot/systemd/repart.nix
@@ -121,4 +121,6 @@ in
       ];
     };
   };
+
+  meta.maintainers = with lib.maintainers; [ nikstur ];
 }
