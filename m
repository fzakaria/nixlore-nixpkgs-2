From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unhandled exception in Pinta 2.0.2 at launch
Date: Tue, 22 Feb 2022 14:13:40 +0000
Message-ID: <161373.c1047838312@nixpkgs.nixlore.dev>
In-Reply-To: <161373@nixpkgs.nixlore.dev>
References: <161373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161373#issuecomment-1047838312
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, I was wrong, it is there, but not in `/share`:
```
[nix-shell:/nix/store/clvis3z8dvvp1mc8cjg4vf9ffk5wnfcx-Pinta-2.0.2]$ tree
.
├── bin
│   └── pinta
├── lib
│   └── Pinta
│       ├── AtkSharp.dll
│       ├── CairoSharp.dll
│       ├── Clipper.dll
│       ├── GdkSharp.dll
│       ├── GioSharp.dll
│       ├── GLibSharp.dll
│       ├── GtkSharp.dll
│       ├── icons
│       │   └── hicolor
│       │       └── 16x16
│       │           ├── actions
│       │           │   ├── about-pinta.png
│       │           │   ├── addins-manage.png
│       │           │   ├── edit-selection-erase.png
│       │           │   ├── edit-selection-fill.png
│       │           │   ├── edit-selection-invert.png
│       │           │   ├── edit-selection-none.png
│       │           │   ├── help-bug.png
│       │           │   ├── help-translate.png
│       │           │   ├── help-website.png
│       │           │   ├── image-crop.png
│       │           │   ├── image-flatten.png
│       │           │   ├── image-flip-horizontal.png
│       │           │   ├── image-flip-vertical.png
│       │           │   ├── image-resize-canvas.png
│       │           │   ├── image-resize.png
│       │           │   ├── image-rotate-180.png
│       │           │   ├── image-rotate-90ccw.png
│       │           │   ├── image-rotate-90cw.png
│       │           │   ├── layer-delete.png
│       │           │   ├── layer-duplicate.png
│       │           │   ├── layer-flip-horizontal.png
│       │           │   ├── layer-flip-vertical.png
│       │           │   ├── layer-import.png
│       │           │   ├── layer-mergedown.png
│       │           │   ├── layer-move-down.png
│       │           │   ├── layer-move-up.png
│       │           │   ├── layer-new.png
│       │           │   ├── layer-properties.png
│       │           │   ├── layer-rotatezoom.png
│       │           │   ├── resize-canvas-base.png
│       │           │   ├── resize-canvas-down.png
│       │           │   ├── resize-canvas-left.png
│       │           │   ├── resize-canvas-ne.png
│       │           │   ├── resize-canvas-nw.png
│       │           │   ├── resize-canvas-right.png
│       │           │   ├── resize-canvas-se.png
│       │           │   ├── resize-canvas-sw.png
│       │           │   ├── resize-canvas-up.png
│       │           │   ├── tool-clonestamp.png
│       │           │   ├── tool-colorpicker.png
│       │           │   ├── tool-colorpicker-previoustool.png
│       │           │   ├── tool-ellipse.png
│       │           │   ├── tool-eraser.png
│       │           │   ├── tool-freeformshape.png
│       │           │   ├── tool-gradient.png
│       │           │   ├── tool-line.png
│       │           │   ├── tool-move.png
│       │           │   ├── tool-move-selection.png
│       │           │   ├── tool-paintbrush.png
│       │           │   ├── tool-paintbucket.png
│       │           │   ├── tool-pan.png
│       │           │   ├── tool-pencil.png
│       │           │   ├── tool-recolor.png
│       │           │   ├── tool-rectangle.png
│       │           │   ├── tool-rectangle-rounded.png
│       │           │   ├── tool-select-ellipse.png
│       │           │   ├── tool-select-lasso.png
│       │           │   ├── tool-select-magicwand.png
│       │           │   ├── tool-select-rectangle.png
│       │           │   ├── tool-text.png
│       │           │   ├── tool-zoom.png
│       │           │   ├── view-grid.png
│       │           │   ├── view-rulers.png
│       │           │   ├── view-zoom-100.png
│       │           │   ├── view-zoom-in.png
│       │           │   ├── view-zoom-out.png
│       │           │   ├── view-zoom-selection.png
│       │           │   └── view-zoom-window.png
│       │           └── status
│       │               ├── antialiasing-disabled.png
│       │               ├── antialiasing-enabled.png
│       │               ├── blending-normal.png
│       │               ├── blending-overwrite.png
│       │               ├── colormode-color.png
│       │               ├── colormode-transparency.png
│       │               ├── cursor-position.png
│       │               ├── fillstyle-background.png
│       │               ├── fillstyle-fill.png
│       │               ├── fillstyle-outlinefill.png
│       │               ├── fillstyle-outline.png
│       │               ├── gradient-conical.png
│       │               ├── gradient-diamond.png
│       │               ├── gradient-linear.png
│       │               ├── gradient-linear-reflected.png
│       │               ├── gradient-radial.png
│       │               ├── sampling-1x1.png
│       │               ├── sampling-3x3.png
│       │               ├── sampling-5x5.png
│       │               ├── sampling-7x7.png
│       │               └── sampling-9x9.png
│       ├── ICSharpCode.SharpZipLib.dll
│       ├── NGettext.dll
│       ├── PangoSharp.dll
│       ├── Pinta
│       ├── Pinta.Core.dll
│       ├── Pinta.Core.pdb
│       ├── Pinta.deps.json
│       ├── Pinta.dll
│       ├── Pinta.Docking.dll
│       ├── Pinta.Docking.pdb
│       ├── Pinta.Effects.dll
│       ├── Pinta.Effects.pdb
│       ├── Pinta.Gui.Widgets.dll
│       ├── Pinta.Gui.Widgets.pdb
│       ├── Pinta.pdb
│       ├── Pinta.Resources.dll
│       ├── Pinta.Resources.pdb
│       ├── Pinta.runtimeconfig.json
│       ├── Pinta.Tools.dll
│       └── Pinta.Tools.pdb
└── share
// snip
```
