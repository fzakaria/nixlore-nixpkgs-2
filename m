From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/evolution: enable gnome-keyring
Date: Sun, 08 Nov 2020 13:45:45 +0000
Message-ID: <103135.patch.f45f22d51901@nixpkgs.nixlore.dev>
In-Reply-To: <103135@nixpkgs.nixlore.dev>
References: <103135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103135/commits/f45f22d51901eb85a6bd4628681bcbf2732655af
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/gnome3/evolution-data-server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktops/gnome3/evolution-data-server.nix b/nixos/modules/services/desktops/gnome3/evolution-data-server.nix
index 12f13f729790..749f12b86bc8 100644
--- a/nixos/modules/services/desktops/gnome3/evolution-data-server.nix
+++ b/nixos/modules/services/desktops/gnome3/evolution-data-server.nix
@@ -53,6 +53,7 @@ with lib;
           enable = true;
           plugins = [ pkgs.evolution ] ++ config.programs.evolution.plugins;
         };
+        services.gnome3.gnome-keyring.enable = true;
       })
     ];
 }
