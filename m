From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: add unzip; remove autoupdater; unstable-2022-06-10 -> unstable-2022-06-27
Date: Fri, 01 Jul 2022 20:46:53 +0000
Message-ID: <179808.rc912242283@nixpkgs.nixlore.dev>
In-Reply-To: <179808.rc912228272@nixpkgs.nixlore.dev>
References: <179808@nixpkgs.nixlore.dev> <179808.rc912228272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179808#discussion_r912242283
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/openasar.nix b/pkgs/applications/networking/instant-messengers/discord/openasar.nix
> @@ -1,16 +1,28 @@
> [...]
>      repo = "OpenAsar";
> -    rev = "c6f2f5eb7827fea14cb4c54345af8ff6858c633a";
> -    sha256 = "m6e/WKGgkR8vjKcHSNdWE25MmDQM1Z3kgB24OJgbw/w=";
> +    rev = "6f7505fb91a07035d3661a3a7bf68b3018ddfd82";
> +    sha256 = "2tb6OgYOnpryiyk7UH39sgzwtGJf9hNOpy74YqLI+Uk=";
>    };
>  
> +  patchPhase = ''

Yeah, `postPatch` definitely looks better.
