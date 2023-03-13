From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_[staging]_ffmpeg:_ffmpeg=5F4_=E2=86=92_ffmpeg?= =?utf-8?q?=5F5?=
Date: Mon, 13 Mar 2023 22:43:27 +0000
Message-ID: <218309.c1467076796@nixpkgs.nixlore.dev>
In-Reply-To: <218309@nixpkgs.nixlore.dev>
References: <218309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218309#issuecomment-1467076796
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was the conflict:
```
--- a/pkgs/applications/gis/zombietrackergps/default.nix
+++ b/pkgs/applications/gis/zombietrackergps/default.nix
@@@ -62,6 -62,6 +62,11 @@@ mkDerivation rec 
      license = licenses.gpl3Plus;
      maintainers = with maintainers; [ sohalt ];
      platforms = platforms.linux;
++<<<<<<< HEAD
 +    broken = true;  # doesn't build with latest Marble
++||||||| parent of 4eafc2c0c16 (tree-wide: mark broken packages as such)
++=======
+     broken = true;
++>>>>>>> 4eafc2c0c16 (tree-wide: mark broken packages as such)
    };
  }
```
