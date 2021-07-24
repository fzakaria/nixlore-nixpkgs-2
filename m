From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackshades: 1.1.1 -> 1.3.1
Date: Sat, 24 Jul 2021 22:27:14 +0000
Message-ID: <131315.rc676051806@nixpkgs.nixlore.dev>
In-Reply-To: <131315.patch.6d76262230ca@nixpkgs.nixlore.dev>
References: <131315@nixpkgs.nixlore.dev> <131315.patch.6d76262230ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131315#discussion_r676051806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/blackshades/default.nix b/pkgs/games/blackshades/default.nix
> @@ -1,18 +1,18 @@
> [...]
> -    sha256 = "1gx43hcqahbd21ib8blhzmsrwqfzx4qy7f10ck0mh2zc4bfihz64";
> +    sha256 = "0yzp74ynkcp6hh5m4zmvrgx5gwm186hq7p3m7qkww54qdyijb3rv";
>    };
>  
> -  buildInputs = [ SDL SDL_image libGLU libGL openal libvorbis freealut ];
> +  buildInputs = [ SDL stb libGLU libGL openal libvorbis freealut ];
>  
>    patchPhase = ''

```suggestion
  postPatch = ''
```
