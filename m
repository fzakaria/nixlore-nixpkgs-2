From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: 1.20.3 -> 1.21.1
Date: Wed, 11 Jan 2023 19:41:34 +0000
Message-ID: <210157.r1244508310@nixpkgs.nixlore.dev>
In-Reply-To: <210157@nixpkgs.nixlore.dev>
References: <210157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210157#pullrequestreview-1244508310
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 210157` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- llpp

  49 packages built:

- arcanPackages.all-wrapped
- arcanPackages.arcan
- arcanPackages.arcan-wrapped
- arcanPackages.cat9-wrapped
- arcanPackages.durden-wrapped
- arcanPackages.pipeworld-wrapped
- arcanPackages.prio-wrapped
- arcanPackages.xarcan
- beamerpresenter (beamerpresenter-mupdf)
- cups-filters
- foomatic-db
- foomatic-db-ppds
- foomatic-db-ppds-withNonfreeDb
- glaxnimate
- img2pdf (python310Packages.img2pdf)
- manga-cli
- mcomix
- mirage-im
- mupdf
- ocrmypdf (python310Packages.ocrmypdf)
- paperless-ngx
- pdfarranger
- python310Packages.Nikola
- python310Packages.cairocffi
- python310Packages.cairosvg
- python310Packages.graphite-web
- python310Packages.pikepdf
- python310Packages.pygal
- python310Packages.pymupdf
- python310Packages.wavedrom
- python39Packages.Nikola
- python39Packages.cairocffi
- python39Packages.cairosvg
- python39Packages.graphite-web
- python39Packages.img2pdf
- python39Packages.ocrmypdf
- python39Packages.pikepdf
- python39Packages.pygal
- python39Packages.pymupdf
- python39Packages.wavedrom
- qtile
- sioyek
- skytemple
- splix
- streamdeck-ui
- system-config-printer
- termpdfpy
- xsser
- zathura

[Changelog](https://git.ghostscript.com/?p=mupdf.git;a=blob;f=CHANGES;hb=1.21.1)

`llpp` is also broken on master. `mupdf` and `mutool draw` works.

Reviewed-by: raphaelr <raphaelr@users.noreply.github.com>
