From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grass: 7.8.6 -> 8.0.1
Date: Tue, 22 Mar 2022 20:35:01 +0000
Message-ID: <165324.c1075612297@nixpkgs.nixlore.dev>
In-Reply-To: <165324@nixpkgs.nixlore.dev>
References: <165324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165324#issuecomment-1075612297
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-env -f $NIXPKGS -iA grass
$ ~/.nix-profile/bin/grass
Starting GRASS GIS...
Cleaning up temporary files...

          __________  ___   __________    _______________
         / ____/ __ \/   | / ___/ ___/   / ____/  _/ ___/
        / / __/ /_/ / /| | \__ \\_  \   / / __ / / \__ \
       / /_/ / _, _/ ___ |___/ /__/ /  / /_/ // / ___/ /
       \____/_/ |_/_/  |_/____/____/   \____/___//____/

Welcome to GRASS GIS 8.0.1
GRASS GIS homepage:                      https://grass.osgeo.org
This version running through:            Z Shell (/bin/zsh)
Help is available with the command:      g.manual -i
See the licence terms with:              g.version -c
See citation options with:               g.version -x
If required, restart the GUI with:       g.gui wxpython
When ready to quit enter:                exit

Launching <wxpython> GUI in the background, please wait...
GRASS : nixpkgs > This program needs access to the screen. Please run with a                                                                                   Mapset <PERMANENT> in <world_latlong_wgs84>
Framework build of python, and only when you are logged in
on the main display of your Mac.
```
As of now, the GUI still doesn't work on darwin, but that was true for grass 7 as well. I was able to run a few `g.proj` commands as an example test, so it seems like it's working okay in text mode.
