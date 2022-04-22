From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] nixos/weblate: remove postgresql password and port as we use the unix socket anyway
Date: Fri, 22 Apr 2022 14:03:21 +0000
Message-ID: <169797.patch.0b20e7f1ee21@nixpkgs.nixlore.dev>
In-Reply-To: <169797@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797/commits/0b20e7f1ee219fa303d1ee217527e0b14f495e11
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/weblate.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
index c2ed218ae2dc..07d93e7f2a54 100644
--- a/nixos/modules/services/web-apps/weblate.nix
+++ b/nixos/modules/services/web-apps/weblate.nix
@@ -24,8 +24,6 @@ let
         "HOST": "/run/postgresql",
         "NAME": "weblate",
         "USER": "weblate",
-        "PASSWORD": "",
-        "PORT": ""
       }
     }
 
