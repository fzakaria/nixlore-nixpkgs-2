From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygame: enable test suite
Date: Thu, 22 Jul 2021 10:20:54 +0000
Message-ID: <131011.rc674673413@nixpkgs.nixlore.dev>
In-Reply-To: <131011.patch.b2a2882a969d@nixpkgs.nixlore.dev>
References: <131011@nixpkgs.nixlore.dev> <131011.patch.b2a2882a969d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131011#discussion_r674673413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame/default.nix b/pkgs/development/python-modules/pygame/default.nix
> @@ -39,6 +37,15 @@ buildPythonPackage rec {
> [...]
> +    export SDL_VIDEODRIVER=dummy
> +    export SDL_AUDIODRIVER=disk
> +    export SDL_DISKAUDIOFILE=/dev/null
> +  '';
> +
>    meta = with lib; {
>      description = "Python library for games";
>      homepage = "http://www.pygame.org/";

```suggestion
    homepage = "https://www.pygame.org/";
```
