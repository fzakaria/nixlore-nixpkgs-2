From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slade: 3.1.1.5 -> 3.2.1
Date: Tue, 04 Oct 2022 08:43:40 +0000
Message-ID: <193973.rc986596651@nixpkgs.nixlore.dev>
In-Reply-To: <193973.patch.5be149a0ae10@nixpkgs.nixlore.dev>
References: <193973@nixpkgs.nixlore.dev> <193973.patch.5be149a0ae10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193973#discussion_r986596651
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slade/default.nix b/pkgs/applications/misc/slade/default.nix
> @@ -1,18 +1,26 @@
> [...]
> -    sha256 = "0mdn59jm6ab4cdh99bgvadif3wdlqmk5mq635gg7krq35njgw6f6";
> +    sha256 = "sha256-KFRX3sfI//Op/h/EfEuAZOY22RO5qNXmvhSksC0aS4U=";
>    };
>  
>    nativeBuildInputs = [ cmake pkg-config zip ];
> -  buildInputs = [ wxGTK gtk2 sfml fluidsynth curl freeimage ftgl glew ];
> +  buildInputs =
> +    [ wxGTK gtk2 sfml fluidsynth curl freeimage ftgl glew lua mpg123 ];

```suggestion
  buildInputs = [
    wxGTK
    gtk2
    sfml
    fluidsynth
    curl
    freeimage
    ftgl
    glew
    lua
    mpg123
  ];
```
