From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: add libpng to sagelib, import package update patches
Date: Fri, 17 Mar 2023 20:55:53 +0000
Message-ID: <221718.c1474395046@nixpkgs.nixlore.dev>
In-Reply-To: <221718@nixpkgs.nixlore.dev>
References: <221718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221718#issuecomment-1474395046
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like sage still has doctests failing on master:

```
src/doc/en/prep/Quickstarts/Multivariable-Calculus.rst  # 1 doctest failed
src/doc/en/prep/Advanced-2DPlotting.rst  # 1 doctest failed
src/sage/misc/persist.pyx  # 1 doctest failed
src/sage/plot/complex_plot.pyx  # 3 doctests failed
src/sage/plot/histogram.py  # 1 doctest failed
src/sage/repl/attach.py  # 1 doctest failed
src/sage/plot/plot3d/plot_field3d.py  # 7 doctests failed
src/sage/repl/ipython_extension.py  # 2 doctests failed
src/sage/plot/multigraphics.py  # 1 doctest failed
src/sage/plot/contour_plot.py  # 2 doctests failed
src/sage/plot/graphics.py  # 1 doctest failed
```

@amesgen, would you like to take a look?
