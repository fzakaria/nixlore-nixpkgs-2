From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ssl: 0.5.9 -> 0.5.10
Date: Thu, 04 Feb 2021 08:08:09 +0000
Message-ID: <111798.c773115841@nixpkgs.nixlore.dev>
In-Reply-To: <111798@nixpkgs.nixlore.dev>
References: <111798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111798#issuecomment-773115841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111798` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- opa: log was empty
```
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nixbuilder for '/nix/store/n4xcfgbwj56zx3gwrgsy61nr0vx118m8-gtksourceview-2.10.5.drv' failed with exit code 2; last 10 log lines:
  libtoolize: copying file 'm4/libtool.m4'
    libtoolize: copying file 'm4/ltoptions.m4'
	  libtoolize: copying file 'm4/ltsugar.m4'
	    libtoolize: copying file 'm4/ltversion.m4'
		  libtoolize: copying file 'm4/lt~obsolete.m4'
		    autoreconf: running: intltoolize --copy --force
			  You should update your 'aclocal.m4' by running aclocal.
			    autoreconf: running: gtkdocize --copy
				  Can't exec "gtkdocize": No such file or directory at /nix/store/i5v4arhpxx5i0xvwwcx134jjq2r2wjb1-autoconf-2.70/share/autoconf/Autom4te/FileUtils.pm line 293.
				    autoreconf: error: gtkdocize failed with exit status: 2
					error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix1 dependencies of derivation '/nix/store/7jm8np7p2c4p9vabinynis3077zigch5-lablgtk-2.18.5.drv' failed to build
					error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix1 dependencies of derivation '/nix/store/2p5xy5d8qjj57zls1kapgi28mkbi0hhr-ocamlgraph-1.8.8.drv' failed to build
					error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix1 dependencies of derivation '/nix/store/zhh42vz0ly5bz4ihdmrp8mv49i9wxvg2-opa-4310.drv' failed to build
```
