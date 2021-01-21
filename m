From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libinput: add missing renamed module
Date: Thu, 21 Jan 2021 22:55:51 +0000
Message-ID: <110403.patch.c6cf9bcf0b9a@nixpkgs.nixlore.dev>
In-Reply-To: <110403@nixpkgs.nixlore.dev>
References: <110403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110403/commits/c6cf9bcf0b9ab414ea1fef2da407ac322959e49c
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related PR #108909.
---
 nixos/modules/services/x11/hardware/libinput.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
index 631fb8247689..9b0757153cc2 100644
--- a/nixos/modules/services/x11/hardware/libinput.nix
+++ b/nixos/modules/services/x11/hardware/libinput.nix
@@ -226,6 +226,7 @@ in {
       "horizontalScrolling"
       "sendEventsMode"
       "tapping"
+      "tappingDragLock"
       "disableWhileTyping"
       "additionalOptions"
     ]);
