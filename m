From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcsxcad: init at 0.6.2
Date: Mon, 10 Aug 2020 18:41:22 +0000
Message-ID: <95100.c671521983@nixpkgs.nixlore.dev>
In-Reply-To: <95100@nixpkgs.nixlore.dev>
References: <95100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95100#issuecomment-671521983
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I don't see the gui being installed:
```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-95100]$ tree results/qcsxcad
results/qcsxcad
├── include
│   └── QCSXCAD
│       ├── export_pov.h
│       ├── export_x3d.h
│       ├── QCSGridEditor.h
│       ├── QCSPrimEditor.h
│       ├── QCSPropEditor.h
│       ├── QCSTreeWidget.h
│       ├── QCSXCAD_Global.h
│       ├── QCSXCAD.h
│       ├── QParameterGui.h
│       ├── QVTKStructure.h
│       ├── vtkInteractorStyleRubberBand2DPlane.h
│       └── VTKPrimitives.h
└── lib
    ├── libQCSXCAD.so -> libQCSXCAD.so.0
    ├── libQCSXCAD.so.0 -> libQCSXCAD.so.0.6.2
    └── libQCSXCAD.so.0.6.2

3 directories, 15 files
```
