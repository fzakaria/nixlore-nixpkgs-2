From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocketchat-desktop: libgpgerror -> libgpg-error
Date: Tue, 19 Oct 2021 10:03:33 +0000
Message-ID: <142193.patch.df01e159f687@nixpkgs.nixlore.dev>
In-Reply-To: <142193@nixpkgs.nixlore.dev>
References: <142193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142193/commits/df01e159f68771a4f293a84f73d3625a047860d9
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/rocketchat-desktop/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/rocketchat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/rocketchat-desktop/default.nix
index 0c62fc60d299..36e7a651eb3e 100644
--- a/pkgs/applications/networking/instant-messengers/rocketchat-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/rocketchat-desktop/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     cairo
     cups
     expat
-    libgpgerror
+    libgpg-error
     alsa-lib
     nspr
     nss
