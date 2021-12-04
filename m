From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilo: make sure scripts and manpages are installed properly
Date: Sat, 04 Dec 2021 17:01:25 +0000
Message-ID: <148144.c986058629@nixpkgs.nixlore.dev>
In-Reply-To: <148144@nixpkgs.nixlore.dev>
References: <148144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148144#issuecomment-986058629
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

````
+; git grep lilo|cat
pkgs/development/python-modules/pyturbojpeg/default.nix:    homepage = "https://github.com/lilohuang/PyTurboJPEG";
pkgs/tools/X11/ffcast/default.nix:    owner = "lolilolicon";
pkgs/tools/X11/ffcast/default.nix:    homepage = "https://github.com/lolilolicon/FFcast";
pkgs/tools/X11/xrectsel/default.nix:    owner = "lolilolicon";
pkgs/tools/X11/xrectsel/default.nix:    homepage = "https://github.com/lolilolicon/xrectsel";
pkgs/tools/misc/lilo/default.nix:  pname = "lilo";
pkgs/tools/misc/lilo/default.nix:    url = "https://www.joonet.de/lilo/ftp/sources/${pname}-${version}.tar.gz";
pkgs/tools/misc/lilo/default.nix:    homepage = "https://www.joonet.de/lilo/";
pkgs/top-level/all-packages.nix:  lilo = callPackage ../tools/misc/lilo { };
````

Looks like everything is okay, LILO is a leaf package.
