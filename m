From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Sun, 09 Apr 2023 12:23:23 +0000
Message-ID: <206495.c1501117401@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1501117401
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deftdawg I'm using amdgpu/ryzen

@zhaofengli thanks for the bump, unfortunately my build is failing now:

```log
error: builder for '/nix/store/2j25iypkrl00xlq8qvf12jjrgrmfrik7-bambu-studio-01.05.00.61.drv' failed with exit code 2;
       last 10 log lines:
       >       |
       > /build/source/src/slic3r/GUI/Plater.cpp:2910: note: 'current_width' was declared here
       >  2910 |     int current_width, current_depth, current_height;
       >       |
       > [100%] Linking CXX static library liblibslic3r_gui.a
       > /nix/store/bfbp3ypd9nm3fapz634gvvs738blrl0y-gcc-wrapper-12.2.0/bin/ar: unable to copy file 'liblibslic3r_gui.a'; reason: Success
       > make[2]: *** [src/slic3r/CMakeFiles/libslic3r_gui.dir/build.make:3750: src/slic3r/liblibslic3r_gui.a] Error 1
       > make[2]: *** Deleting file 'src/slic3r/liblibslic3r_gui.a'
       > make[1]: *** [CMakeFiles/Makefile2:1093: src/slic3r/CMakeFiles/libslic3r_gui.dir/all] Error 2
       > make: *** [Makefile:146: all] Error 2
       For full logs, run 'nix log /nix/store/2j25iypkrl00xlq8qvf12jjrgrmfrik7-bambu-studio-01.05.00.61.drv'.
```
