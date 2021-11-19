From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kitsas:_3.0_=E2=86=92_3.1.1,_enable_on_darwin?=
Date: Fri, 19 Nov 2021 12:46:30 +0000
Message-ID: <146611.rc753162317@nixpkgs.nixlore.dev>
In-Reply-To: <146611.patch.d49cad9badd6@nixpkgs.nixlore.dev>
References: <146611@nixpkgs.nixlore.dev> <146611.patch.d49cad9badd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146611#discussion_r753162317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kitsas/default.nix b/pkgs/applications/office/kitsas/default.nix
> @@ -1,51 +1,46 @@
> [...]
> +  buildInputs = [ qtsvg poppler libzip ];
>  
>    # We use a separate build-dir as otherwise ld seems to get confused between
>    # directory and executable name on buildPhase.
>    preConfigure = ''
> -    mkdir build-linux
> -    cd build-linux
> +    mkdir build && cd build

```suggestion
    mkdir build
    cd build
```
