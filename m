From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa: 23.0.3 -> 23.1.1
Date: Sun, 28 May 2023 14:41:30 +0000
Message-ID: <233220.c1566160418@nixpkgs.nixlore.dev>
In-Reply-To: <233220@nixpkgs.nixlore.dev>
References: <233220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233220#issuecomment-1566160418
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remaining mesa reverse dependencies on Darwin:

```
/nix/store/jd7nlp3y4j33srbjc0i1hsdyv9sa7y2d-libGL-23.1.1.drv 773
/nix/store/mdy8qlbil6v26jklfcddhy1l1k9cs4h5-cl-glfw-opengl-core-20150302-git.drv 345
/nix/store/i0aj8qjgkmc69lm2xdzwh9f6gilvsma2-wxwidgets-3.2.2.1.drv 71
/nix/store/b55gdfijsn844c759qmjsji0p9yf2a7s-gl2ps-1.4.2.drv 62
/nix/store/zk8p0dj2lwza7417rcn023mm1bvr5zga-cl-opengl-20191130-git.drv 54
/nix/store/khw3lq57qsdaa5p1qf3s953m00gf3zdd-SDL2_ttf-2.20.2.drv 35
/nix/store/ffs6846ymka4ln7rdf2lchmsmpqv394r-glu-9.0.2.drv 35
/nix/store/ifrc14r4dkwp5r0p0x0nkin64gk4ip5r-glfw-3.3.8.drv 14
/nix/store/i62307fx5xdfl3d2f5bjyh64gzd0qbnn-smpeg-0.4.5.drv 14
/nix/store/ms77yn9mp9wkk0rnc7qzj1z73yvynzgl-vtk-9.2.6.drv 14
/nix/store/6apfa2ikpazv9x9fd8s250p041abwqy5-xorg-server-21.1.8.drv 13
/nix/store/dpm61k8x28iwcw64qpnj4fwi0rl3prj4-python3.10-pyopengl-3.1.6.drv 10
/nix/store/51ma6983m5gl687d2famgzdjj0wbnv68-freeglut-3.4.0.drv 7
/nix/store/4r6ab16wb7mbqvn5c416g1yhzxgjbzwa-opencascade-occt-7.6.2.drv 7
/nix/store/1n3828z67h0s821jzlg0r7ia7r1pv6r3-SDL_compat-1.2.60.drv 5
/nix/store/9ws2zmsmwca0d0lly0xbig3qya9sb7ir-mplayer-unstable-2022-02-03.drv 5
/nix/store/7xixldk8hv2axjrq8l7ihys1ncxcv3sf-allegro-5.2.8.0.drv 4
/nix/store/qmm41v3rdrzx2crmisxvizrmaj3kps2q-dosbox-0.74-3.drv 4
/nix/store/6c40v0g2vbwc9af94drjnjz1wpdk0p3b-vtk-9.2.6.drv 4
/nix/store/0fjxznp62wrd7fh4c30pwqnci9x147i3-python3.11-pyopengl-3.1.6.drv 3
/nix/store/hpgnmh5pfs33m3abk5mwcah88ffwbiar-irrlichtmt-1.9.0mt10.drv 2
/nix/store/5xk3phsng4whlnw22j3216ccp866m3mh-openscenegraph-3.6.5.drv 2
/nix/store/h7ai5nbwg11n51q8aypcspnsnam9vchm-racket-8.9.drv 2
/nix/store/d0k24jvjl1d6i1d71ishd3w8v07d9hjw-python3.10-vispy-0.12.2.drv 2
/nix/store/gy7qsw05br1rb9glcdmilaccq26r10dd-python3.11-vispy-0.12.2.drv 2
/nix/store/pdcgvldm6zmzbw5ch5qff9pivw25vbpl-vtk-9.2.6.drv 2
/nix/store/3dx3y2fii1sgzbqg0pi1z5fw9y3x6d8i-recastai-unstable-2023-01-02.drv 2
```
