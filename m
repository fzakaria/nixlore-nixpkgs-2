From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] trigger: 0.6.6 -> 0.6.6.1
Date: Fri, 16 Oct 2020 07:02:31 +0000
Message-ID: <100492.rc506104344@nixpkgs.nixlore.dev>
In-Reply-To: <100492.patch.c649259dce99@nixpkgs.nixlore.dev>
References: <100492@nixpkgs.nixlore.dev> <100492.patch.c649259dce99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100492#discussion_r506104344
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/trigger/default.nix b/pkgs/games/trigger/default.nix
> @@ -1,20 +1,23 @@
> [...]
>      url = "mirror://sourceforge/trigger-rally/${name}.tar.gz";
> -    sha256 = "08qa2f2s8zyn42ff6jb1gsi64d916020ixkzvl16kbb88rabqra8";
> +    sha256 = "016bc2hczqscfmngacim870hjcsmwl8r3aq8x03vpf22s49nw23z";
>    };
>  
> -  buildInputs = [ SDL2 freealut SDL2_image openal physfs zlib libGLU libGL glew ];
> +  buildInputs =
> +    [ SDL2 freealut SDL2_image openal physfs zlib libGLU libGL glew tinyxml-2 ];

```suggestion
  buildInputs = [
    SDL2
    freealut
    SDL2_image
    openal
    physfs
    zlib
    libGLU
    libGL
    glew
    tinyxml-2
  ];
```
