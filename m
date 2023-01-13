From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/firefox: remove firefox-wayland
Date: Fri, 13 Jan 2023 16:59:09 +0000
Message-ID: <210557.patch.44828c98c055@nixpkgs.nixlore.dev>
In-Reply-To: <210557@nixpkgs.nixlore.dev>
References: <210557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210557/commits/44828c98c055c0f5a20b01673a6ff1617387583c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7370fcf517830810ceab1fcca65ba634dd85827d)
---
 nixos/modules/programs/firefox.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index f108776aa098..dfd912cdf5c1 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -33,8 +33,6 @@ in
         "firefox-bin"
         "firefox-devedition-bin"
         "firefox-esr"
-        "firefox-esr-wayland"
-        "firefox-wayland"
       ];
     };
 
