From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sat, 10 Oct 2020 21:15:01 +0000
Message-ID: <100066.rc502833007@nixpkgs.nixlore.dev>
In-Reply-To: <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r502833007
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -59,7 +172,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper ]
>      ++ optionals (scriptingSupport)
> -      [ python.pkgs.wrapPython ];
> +    [ python.pkgs.wrapPython ];
>  
>    # wrapGAppsHook added the equivalent to ${base}/share
>    # though i noticed no difference without it

Nitpick:

```suggestion
  # We are emulating wrapGAppsHook, along with other variables to the wrapper
```
