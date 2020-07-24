From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grass: GUI fails to launch with "ERROR: wxGUI requires wxPython. No module named wx"
Date: Fri, 24 Jul 2020 16:18:14 +0000
Message-ID: <93664.c663618238@nixpkgs.nixlore.dev>
In-Reply-To: <93664@nixpkgs.nixlore.dev>
References: <93664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93664#issuecomment-663618238
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce that on NixOS stable.

```
$ nix run -f channel:nixos-unstable grass -c grass76 --gui
[24 copied (343.1 MiB), 103.4 MiB DL]
Starting GRASS GIS...
ERROR: wxGUI requires wxPython. No module named wx
You can still use GRASS GIS modules in the command line or in Python.
ERROR: Error in GUI startup. See messages above (if any) and if necessary, please report this error to the GRASS developers.
On systems with package manager, make sure you have the right GUI package, probably named grass-gui, installed.
To run GRASS GIS in text mode use the --text flag.
Use '--help' for further options
     grass76 --help
See also: https://grass.osgeo.org/grass76/manuals/helptext.html
Exiting...
```
