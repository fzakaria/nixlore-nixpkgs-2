From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy340 not working: using the wrong libGL.so file
Date: Tue, 27 Apr 2021 09:36:20 +0000
Message-ID: <120602.c827466500@nixpkgs.nixlore.dev>
In-Reply-To: <120602@nixpkgs.nixlore.dev>
References: <120602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120602#issuecomment-827466500
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, don't have `GLX_EXT_glvnd` either
```
xdpyinfo -queryExtensions | grep -i glx
    GLX  (opcode: 151, base event: 95, base error: 158)
    NV-GLX  (opcode: 155)
```

also

```
ldd /nix/store/*-libglvnd-1.3.2/lib/libGLX.so.0|grep opengl-driver
```
does not find anything
