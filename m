From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 5.1.1 -> 5.2
Date: Tue, 29 Dec 2020 15:37:39 +0000
Message-ID: <107754.c752125925@nixpkgs.nixlore.dev>
In-Reply-To: <107754@nixpkgs.nixlore.dev>
References: <107754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107754#issuecomment-752125925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107754` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages failed to build:

- appcsxcad
- libsForQt5.qcsxcad (libsForQt515.qcsxcad)
- libsForQt512.qcsxcad
- libsForQt514.qcsxcad
- openems
- python37Packages.python-csxcad
- python37Packages.python-openems
- python38Packages.python-csxcad
- python38Packages.python-openems
- python39Packages.python-csxcad
- python39Packages.python-openems

  4 packages built:

- cgal_5
- csxcad
- prusa-slicer
- super-slicer
```
builder for '/nix/store/v4dnvpcj4rhp6jdjbs3bc4jgdk9s4y9z-vtk-qvtk-8.2.0.drv' failed with exit code 2; last 10 log lines:
/build/VTK-8.2.0/Rendering/Qt/vtkQtLabelRenderStrategy.cxx:331:16: error: aggregate 'QPainterPath path' has incomplete type and cannot be defined
331 |   QPainterPath path;
|                ^~~~
/build/VTK-8.2.0/Rendering/Qt/vtkQtLabelRenderStrategy.cxx: In member function 'virtual void vtkQtLabelRenderStrategy::RenderLabel(int*, vtkTextProperty*, vtkUnicodeString)
':              /build/VTK-8.2.0/Rendering/Qt/vtkQtLabelRenderStrategy.cxx:442:18: error: aggregate 'QPainterPath path' has incomplete type and cannot be defined
442 |     QPainterPath path;
|                  ^~~~
make[2]: *** [Rendering/Qt/CMakeFiles/vtkRenderingQt.dir/build.make:108: Rendering/Qt/CMakeFiles/vtkRenderingQt.dir/vtkQtLabelRenderStrategy.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:7603: Rendering/Qt/CMakeFiles/vtkRenderingQt.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
cannot build derivation '/nix/store/m1h5cc42a4vl7xj4j3g3xz69q77wz5hl-qcsxcad-unstable-2020-01-04.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mm3gavw3xascmnyg9372372sznnsh4vy-qcsxcad-unstable-2020-01-04.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zzkz0wx2wm7a5azp6g5v29j6c1zk70b6-qcsxcad-unstable-2020-01-04.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k9xpn8diqzvp0p04m1aqjw9g4xn4pgj9-appcsxcad-unstable-2020-01-04.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k8bisv1jir5k6sllw5r20snnby2rclnv-openems-unstable-2020-02-15.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8bh7mp47hacm3xqhlrb5wval50ka535r-python3.7-python-csxcad-unstable-2020-02-18.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nv5i6d39jjlyrmr3knfmv402vllj4nqf-python3.8-python-csxcad-unstable-2020-02-18.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pjwfp4l8jsi5xljmwvs1mn9pz2nn7vn1-python3.9-python-csxcad-unstable-2020-02-18.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hbva1p4nv9lqplz5xk5j71j8awsi07vz-python3.7-python-openems-unstable-2020-02-15.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/raxvy0ym5fprn3kqvdzcldlw6xgmb4y2-python3.8-python-openems-unstable-2020-02-15.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nlkvc5fvy8jp9kph205v8dnl2cn1gm61-python3.9-python-openems-unstable-2020-02-15.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jgjb8pzk7dg1ij7ggbirmc7k6spc4b0d-env.drv': 11 dependencies couldn't be built
```
