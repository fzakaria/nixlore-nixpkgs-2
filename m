From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnuradio3_8.pkgs.osmosdr: reduce closure size in total by ~300MB
Date: Fri, 29 Apr 2022 11:56:50 +0000
Message-ID: <170811.c1113223588@nixpkgs.nixlore.dev>
In-Reply-To: <170811@nixpkgs.nixlore.dev>
References: <170811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170811#issuecomment-1113223588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
sdrangel> patching script interpreter paths in /nix/store/z147dbni5n28jd38x9plwhyxi33vfgjx-sdrangel-6.18.1
sdrangel> checking for references to /build/ in /nix/store/z147dbni5n28jd38x9plwhyxi33vfgjx-sdrangel-6.18.1...
sdrangel> postPatchMkspecs
review-shell> Error: detected mismatched Qt dependencies:
review-shell>     /nix/store/yyxgp1jd9l03dll9l282csz2sfrhvc4y-qtbase-5.12.10-dev
review-shell>     /nix/store/byyibx4ql3r5w7x5pdbgfbvkc5hzwcdc-qtbase-5.15.3-dev
error: builder for '/nix/store/imn308w7cxchr4w6jz79qh24mggyipgs-review-shell.drv' failed with exit code 1;
       last 3 log lines:
       > Error: detected mismatched Qt dependencies:
       >     /nix/store/yyxgp1jd9l03dll9l282csz2sfrhvc4y-qtbase-5.12.10-dev
       >     /nix/store/byyibx4ql3r5w7x5pdbgfbvkc5hzwcdc-qtbase-5.15.3-dev
       For full logs, run 'nix log /nix/store/imn308w7cxchr4w6jz79qh24mggyipgs-review-shell.drv'.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/170811

40 packages built:
cubicsdr gnss-sdr gnuradio gnuradio3_8 gnuradio3_8Minimal gnuradio3_8Packages.ais gnuradio3_8Packages.gnuradio gnuradio3_8Packages.grnet gnuradio3_8Packages.limesdr gnuradio3_8Packages.osmosdr gnuradio3_8Packages.rds gnuradio3_9 gnuradioMinimal gnuradioPackages.gnuradio gplates gqrx gqrx-gr-audio gqrx-portaudio guglielmo inspectrum libsForQt5.qwt libsForQt512.qwt libsForQt514.qwt openwebrx pothos python310Packages.soapysdr-with-plugins python39Packages.soapysdr-with-plugins qgis qgis-ltr qradiolink qstopmotion rtl_433 sdrangel soapysdr-with-plugins soapyuhd sonic-pi srsran testdisk-qt uhd welle-io

$ nix-shell $USER/.cache/nixpkgs-review/pr-170811/shell.nix
`tig` can view and navigate a git history easily.
Error: detected mismatched Qt dependencies:
    /nix/store/yyxgp1jd9l03dll9l282csz2sfrhvc4y-qtbase-5.12.10-dev
    /nix/store/byyibx4ql3r5w7x5pdbgfbvkc5hzwcdc-qtbase-5.15.3-dev
$ git worktree prun
```
