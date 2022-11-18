From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Fri, 18 Nov 2022 11:32:45 +0000
Message-ID: <180732.rc1026333666@nixpkgs.nixlore.dev>
In-Reply-To: <180732.rc1026045116@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.rc1026045116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r1026333666
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -1,135 +1,228 @@
> [...]
> +    SDL2
> +    fmt
>    ];
> 
> -  dontUseCmakeConfigure = true;
> +  checkInputs = [
> +    parallel
> +    ruby

I've opened #201755 with this fix and an `updateScript` I've been meaning to PR for a while on this package anyway
