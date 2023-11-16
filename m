From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python3Packages.glueviz: init at 1.14.1
Date: Thu, 16 Nov 2023 12:22:48 +0000
Message-ID: <208665.r1734220915@nixpkgs.nixlore.dev>
In-Reply-To: <208665@nixpkgs.nixlore.dev>
References: <208665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208665#pullrequestreview-1734220915
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking pretty good now. Just some final touch ups, and it's ready to merge.

Result of `nixpkgs-review pr 208665` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built:

- python310Packages.echo
- python310Packages.echo.dist
- python310Packages.fast-histogram
- python310Packages.fast-histogram.dist
- python310Packages.glueviz
- python310Packages.glueviz.dist
- python310Packages.mpl-scatter-density
- python310Packages.mpl-scatter-density.dist
- python310Packages.pvextractor
- python310Packages.pvextractor.dist
- python311Packages.echo
- python311Packages.echo.dist
- python311Packages.fast-histogram
- python311Packages.fast-histogram.dist
- python311Packages.glueviz
- python311Packages.glueviz.dist
- python311Packages.mpl-scatter-density
- python311Packages.mpl-scatter-density.dist
- python311Packages.pvextractor
- python311Packages.pvextractor.dist

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored
