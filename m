From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] vgc: init at unstable-2023-05-25
Date: Thu, 08 Jun 2023 12:35:58 +0000
Message-ID: <234109.c1582506011@nixpkgs.nixlore.dev>
In-Reply-To: <234109@nixpkgs.nixlore.dev>
References: <234109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234109#issuecomment-1582506011
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the things that need tpo be installed. However I don't know clearly how it can be done, given that
1. the installer does not work (it just throws a bunch of files to `$out`)
2. I do not know how the files inside `Release` interact with themselves

```
Release
Release/lib
Release/lib/libfmt.so.8.1.1
Release/lib/libfmt.so.8
Release/lib/libfmt.so
Release/lib/libvgccore.so
Release/lib/libvgcstyle.so
Release/lib/libvgcgeometry.so
Release/lib/libvgcvacomplex.so
Release/lib/libvgcgraphics.so
Release/lib/libvgcdom.so
Release/lib/libvgcworkspace.so
Release/lib/libvgcui.so
Release/lib/libvgccanvas.so
Release/lib/libvgctools.so
Release/lib/libvgcapp.so
Release/python
Release/python/vgc
Release/python/vgc/core.cpython-310-x86_64-linux-gnu.so
Release/python/vgc/style.cpython-310-x86_64-linux-gnu.so
Release/python/vgc/geometry.cpython-310-x86_64-linux-gnu.so
Release/python/vgc/graphics.cpython-310-x86_64-linux-gnu.so
Release/python/vgc/dom.cpython-310-x86_64-linux-gnu.so
Release/python/vgc/ui.cpython-310-x86_64-linux-gnu.so
Release/tests
Release/tests/vgc
Release/tests/vgc/core
Release/tests/vgc/geometry
Release/tests/vgc/graphics
Release/bin
Release/bin/vgc.conf
Release/bin/vgcillustration
Release/bin/vgcuitest
Release/resources
Release/resources/ui
Release/resources/ui/stylesheets
Release/resources/ui/stylesheets/default.vgcss
Release/resources/graphics
Release/resources/graphics/fonts
Release/resources/graphics/fonts/SourceSansPro
Release/resources/graphics/fonts/SourceSansPro/LICENSE.md
Release/resources/graphics/fonts/SourceSansPro/TTF
Release/resources/graphics/fonts/SourceSansPro/TTF/SourceSansPro-Regular.ttf
Release/resources/graphics/fonts/Roboto
Release/resources/graphics/fonts/Roboto/LICENSE.txt
Release/resources/graphics/fonts/Roboto/Roboto-Regular.ttf
Release/resources/graphics/fonts/Roboto/Roboto-Italic.ttf
Release/resources/graphics/fonts/Roboto/Roboto-BlackItalic.ttf
Release/resources/graphics/fonts/Roboto/Roboto-ThinItalic.ttf
Release/resources/graphics/fonts/Roboto/Roboto-Light.ttf
Release/resources/graphics/fonts/Roboto/Roboto-BoldItalic.ttf
Release/resources/graphics/fonts/Roboto/Roboto-Medium.ttf
Release/resources/graphics/fonts/Roboto/Roboto-MediumItalic.ttf
Release/resources/graphics/fonts/Roboto/Roboto-Bold.ttf
Release/resources/graphics/fonts/Roboto/Roboto-LightItalic.ttf
Release/resources/graphics/fonts/Roboto/Roboto-Thin.ttf
Release/resources/graphics/fonts/Roboto/Roboto-Black.ttf
Release/resources/graphics/shaders
Release/resources/graphics/shaders/opengl
Release/resources/graphics/shaders/opengl/shader.v.glsl
Release/resources/graphics/shaders/opengl/simple_textured.v.glsl
Release/resources/graphics/shaders/opengl/simple.v.glsl
Release/resources/graphics/shaders/opengl/simple_textured_debug.f.glsl
Release/resources/graphics/shaders/opengl/shader.f.glsl
Release/resources/graphics/shaders/opengl/screen_space_displacement.v.glsl
Release/resources/graphics/shaders/opengl/simple.f.glsl
Release/resources/graphics/shaders/opengl/simple_preview.f.glsl
Release/resources/graphics/shaders/opengl/simple_textured.f.glsl
Release/resources/graphics/shaders/d3d11
Release/resources/graphics/shaders/d3d11/screen_space_displacement.v.hlsl
Release/resources/graphics/shaders/d3d11/simple_textured_debug.f.hlsl
Release/resources/graphics/shaders/d3d11/simple_preview.f.hlsl
Release/resources/graphics/shaders/d3d11/simple.v.hlsl
Release/resources/graphics/shaders/d3d11/simple_textured.v.hlsl
Release/resources/graphics/shaders/d3d11/simple.f.hlsl
Release/resources/graphics/shaders/d3d11/simple_textured.f.hlsl
Release/resources/core
Release/resources/core/version.txt
Release/resources/apps
Release/resources/apps/illustration
Release/resources/apps/illustration/icons
Release/resources/apps/illustration/icons/512.png
Release/resources/apps/uitest
Release/resources/apps/uitest/icons
Release/resources/apps/uitest/icons/512.png
```
