From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoneminder: use ffmpeg instead of ffmpeg_3
Date: Mon, 17 May 2021 10:09:23 +0000
Message-ID: <123343.c842198899@nixpkgs.nixlore.dev>
In-Reply-To: <123343@nixpkgs.nixlore.dev>
References: <123343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123343#issuecomment-842198899
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123343` at 3d92fac4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zoneminder

  20 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/perl' doesn't match anything in file 'scripts/zmsystemctl.pl.in'
Near pkgs/servers/zoneminder/default.nix:198:0:
```
    |
198 |     description = "Video surveillance software system";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/perl' doesn't match anything in file 'scripts/zmcamtool.pl.in'
Near pkgs/servers/zoneminder/default.nix:198:0:
```
    |
198 |     description = "Video surveillance software system";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/perl' doesn't match anything in file 'scripts/zmtrigger.pl.in'
Near pkgs/servers/zoneminder/default.nix:198:0:
```
    |
198 |     description = "Video surveillance software system";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/perl' doesn't match anything in file 'scripts/zmpkg.pl.in'
Near pkgs/servers/zoneminder/default.nix:198:0:
```
    |
198 |     description = "Video surveillance software system";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/perl' doesn't match anything in file 'scripts/zmfilter.pl.in'
Near pkgs/servers/zoneminder/default.nix:198:0:
```
    |
198 |     description = "Video surveillance software system";
    | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/zoneminder/default.nix:91:5:
```
   |
91 |     ./default-to-http-1dot1.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/zoneminder/default.nix:92:5:
```
   |
92 |     ./0001-Don-t-use-file-timestamp-in-cache-filename.patch
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/perl' doesn't match anything in file 'scripts/zmdc.pl.in'
Near pkgs/servers/zoneminder/default.nix:198:0:
```
    |
198 |     description = "Video surveillance software system";
    | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/zoneminder/default.nix:201:5:
```
    |
201 |     maintainers = [ ];
    |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin:/usr/bin' doesn't match anything in file 'scripts/zmonvif-probe.pl.in'
Near pkgs/servers/zoneminder/default.nix:198:0:
```
    |
198 |     description = "Video surveillance software system";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/perl' doesn't match anything in file 'scripts/zmaudit.pl.in'
Near pkgs/servers/zoneminder/default.nix:198:0:
```
    |
198 |     description = "Video surveillance software system";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/perl' doesn't match anything in file 'scripts/zmtrack.pl.in'
Near pkgs/servers/zoneminder/default.nix:198:0:
```
    |
198 |     description = "Video surveillance software system";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/perl' doesn't match anything in file 'scripts/zmonvif-probe.pl.in'
Near pkgs/servers/zoneminder/default.nix:198:0:
```
    |
198 |     description = "Video surveillance software system";
    | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/zoneminder/default.nix:200:5:
```
    |
200 |     license = licenses.gpl3;
    |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/perl' doesn't match anything in file 'scripts/zmrecover.pl.in'
Near pkgs/servers/zoneminder/default.nix:198:0:
```
    |
198 |     description = "Video surveillance software system";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin:/usr/bin' doesn't match anything in file 'misc/com.zoneminder.systemctl.policy.in'
Near pkgs/servers/zoneminder/default.nix:198:0:
```
    |
198 |     description = "Video surveillance software system";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/perl' doesn't match anything in file 'scripts/zmstats.pl.in'
Near pkgs/servers/zoneminder/default.nix:198:0:
```
    |
198 |     description = "Video surveillance software system";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/perl' doesn't match anything in file 'scripts/zmtelemetry.pl.in'
Near pkgs/servers/zoneminder/default.nix:198:0:
```
    |
198 |     description = "Video surveillance software system";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/perl' doesn't match anything in file 'scripts/zmcontrol.pl.in'
Near pkgs/servers/zoneminder/default.nix:198:0:
```
    |
198 |     description = "Video surveillance software system";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin:/usr/bin' doesn't match anything in file 'scripts/zmsystemctl.pl.in'
Near pkgs/servers/zoneminder/default.nix:198:0:
```
    |
198 |     description = "Video surveillance software system";
    | ^
```
--------

Result of `nixpkgs-review pr 123343` at 3d92fac4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zoneminder
