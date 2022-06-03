From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/servers/x11/xorg/overrides.nix
Date: Fri, 03 Jun 2022 08:44:36 +0000
Message-ID: <176074.patch.97acd9dd773c@nixpkgs.nixlore.dev>
In-Reply-To: <176074@nixpkgs.nixlore.dev>
References: <176074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176074/commits/97acd9dd773c8d4214ef5ffed85cfda1541340a4
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 609d64882e65..8ce406d836b6 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -881,7 +881,7 @@ self: super:
     patches = [
       # Pull upstream fix for -fno-common toolchains.
       (fetchpatch {
-        name ="fno-common.patch";
+        name = "fno-common.patch";
         url = "https://github.com/freedesktop/openchrome-xf86-video-openchrome/commit/edb46574d4686c59e80569ba236d537097dcdd0e.patch";
         sha256 = "0xqawg9zzwb7x5vaf3in60isbkl3zfjq0wcnfi45s3hiii943sxz";
       })
