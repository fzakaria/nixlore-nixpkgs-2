From: "GKasparov" <mizozahr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/31] picom-next: add picom reference
Date: Tue, 19 Oct 2021 05:14:24 +0000
Message-ID: <142171.patch.48db58f3fd42@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/48db58f3fd42e4e18770295a5df82b9cf71b8d6c
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/picom/picom-next.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/picom/picom-next.nix b/pkgs/applications/window-managers/picom/picom-next.nix
index 1adb79260e95..2084a07f8b5c 100644
--- a/pkgs/applications/window-managers/picom/picom-next.nix
+++ b/pkgs/applications/window-managers/picom/picom-next.nix
@@ -1,3 +1,5 @@
+{ fetchFromGitHub, picom }:
+
 picom.overrideAttrs (oldAttrs: rec {
   pname = "picom-next";
     version = "unstable-2021-11-01";
@@ -9,4 +11,3 @@ picom.overrideAttrs (oldAttrs: rec {
       };
     meta.maintainers = with maintainers; oldAttrs.maintainers ++ [ GKasparov ];
   })
-
