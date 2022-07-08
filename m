From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: init at 8.0.0
Date: Fri, 08 Jul 2022 01:33:45 +0000
Message-ID: <179990.rc916392166@nixpkgs.nixlore.dev>
In-Reply-To: <179990.patch.b151a79d106b@nixpkgs.nixlore.dev>
References: <179990@nixpkgs.nixlore.dev> <179990.patch.b151a79d106b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179990#discussion_r916392166
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/renpy/default.nix b/pkgs/development/interpreters/renpy/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      --set PYTHONPATH $PYTHONPATH \
> +      --add-flags "-O $out/share/renpy/renpy.py"
> +  '';
> +
> +  NIX_CFLAGS_COMPILE = "-I${pygame_sdl2}/include/${python.libPrefix}";
> +
> +  meta = with lib; {
> +    description = "Ren'Py Visual Novel Engine";

```suggestion
    description = "Visual Novel Engine";
```
