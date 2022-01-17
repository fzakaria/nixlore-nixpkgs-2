From: "David Houston" <houstdav000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/virtualisation/linode-image: Add maintainer
Date: Mon, 17 Jan 2022 22:33:49 +0000
Message-ID: <155426.patch.ccf6019a037d@nixpkgs.nixlore.dev>
In-Reply-To: <155426@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426/commits/ccf6019a037dfb84516ee53ab9117d8e39c94851
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Houston <houstdav000@gmail.com>
---
 nixos/modules/virtualisation/linode-image.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/virtualisation/linode-image.nix b/nixos/modules/virtualisation/linode-image.nix
index cb06487b009b..f8d212d9cda0 100644
--- a/nixos/modules/virtualisation/linode-image.nix
+++ b/nixos/modules/virtualisation/linode-image.nix
@@ -61,4 +61,6 @@ in
       inherit config lib pkgs;
     };
   };
+
+  meta.maintainers = with maintainers; [ houstdav000 ];
 }
