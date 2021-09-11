From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduke32: implement proper macOS support
Date: Sat, 11 Sep 2021 22:55:34 +0000
Message-ID: <137447.rc706701131@nixpkgs.nixlore.dev>
In-Reply-To: <137447.patch.acdec49e965b@nixpkgs.nixlore.dev>
References: <137447@nixpkgs.nixlore.dev> <137447.patch.acdec49e965b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137447#discussion_r706701131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/eduke32/default.nix b/pkgs/games/eduke32/default.nix
> @@ -16,21 +17,37 @@ let
> [...]
> +    gtk2
> +    libGL
> +    libGLU
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.AGL
> +    darwin.apple_sdk.frameworks.Cocoa
> +    darwin.apple_sdk.frameworks.GLUT
> +    darwin.apple_sdk.frameworks.OpenGL

```suggestion
    AGL
    Cocoa
    GLUT
    OpenGL
```
