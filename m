From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyLaTeX: init at 1.4.2
Date: Sat, 30 Dec 2023 21:15:06 +0000
Message-ID: <203093.r1799589184@nixpkgs.nixlore.dev>
In-Reply-To: <203093@nixpkgs.nixlore.dev>
References: <203093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203093#pullrequestreview-1799589184
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 203093` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python310Packages.pylatex
- python310Packages.pylatex.dist
- python311Packages.pylatex
- python311Packages.pylatex.dist
```
[nix-shell:/dev/shm/nixpkgs-review/pr-203093]$ nix-shell -I nixpkgs=nixpkgs/ -p python3Packages.pylatex --pure --run python3
Python 3.11.6 (main, Oct  2 2023, 13:45:54) [GCC 12.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import pylatex
>>> pylatex.
pylatex.Alignat(              pylatex.HorizontalSpace(      pylatex.NewPage(              pylatex.TextBlock(            pylatex.errors
pylatex.Autoref(              pylatex.HugeText(             pylatex.NoEscape(             pylatex.TextColor(            pylatex.escape_latex(
pylatex.Axis(                 pylatex.Hyperref(             pylatex.Package(              pylatex.TikZ(                 pylatex.figure
pylatex.Center(               pylatex.Itemize(              pylatex.PageStyle(            pylatex.TikZCoordinate(       pylatex.frames
pylatex.Chapter(              pylatex.Label(                pylatex.Pageref(              pylatex.TikZDraw(             pylatex.headfoot
pylatex.ColumnType(           pylatex.LargeText(            pylatex.Plot(                 pylatex.TikZNode(             pylatex.labelref
pylatex.Command(              pylatex.LineBreak(            pylatex.Quantity(             pylatex.TikZNodeAnchor(       pylatex.lists
pylatex.Description(          pylatex.LongTable(            pylatex.Ref(                  pylatex.TikZOptions(          pylatex.math
pylatex.Document(             pylatex.LongTabu(             pylatex.Section(              pylatex.TikZPath(             pylatex.package
pylatex.Enumerate(            pylatex.LongTabularx(         pylatex.SmallText(            pylatex.TikZPathList(         pylatex.position
pylatex.Eqref(                pylatex.Marker(               pylatex.StandAloneGraphic(    pylatex.TikZScope(            pylatex.quantities
pylatex.FBox(                 pylatex.Math(                 pylatex.SubFigure(            pylatex.TikZUserPath(         pylatex.section
pylatex.Figure(               pylatex.Matrix(               pylatex.Subsection(           pylatex.UnsafeCommand(        pylatex.simple_page_number()
pylatex.FlushLeft(            pylatex.MdFramed(             pylatex.Subsubsection(        pylatex.VectorName(           pylatex.table
pylatex.FlushRight(           pylatex.MediumText(           pylatex.Table(                pylatex.VerticalSpace(        pylatex.tikz
pylatex.Foot(                 pylatex.MiniPage(             pylatex.TableRowSizeError(    pylatex.base_classes          pylatex.utils
pylatex.FootnoteText(         pylatex.MultiColumn(          pylatex.Tabu(                 pylatex.basic
pylatex.HFill(                pylatex.MultiRow(             pylatex.Tabular(              pylatex.config
pylatex.Head(                 pylatex.NewLine(              pylatex.Tabularx(             pylatex.document
```
Build results look fine, and the derivation seem looks fine for me.

I managed to make the tests run as well, please apply the suggestions.

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
