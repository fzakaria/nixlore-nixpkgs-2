From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] devilutionx: 1.3.0 -> 1.4.0
Date: Sun, 17 Apr 2022 04:42:22 +0000
Message-ID: <169005.rc851701886@nixpkgs.nixlore.dev>
In-Reply-To: <169005.rc851699789@nixpkgs.nixlore.dev>
References: <169005@nixpkgs.nixlore.dev> <169005.rc851699789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169005#discussion_r851701886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL_audiolib/default.nix b/pkgs/development/libraries/SDL_audiolib/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    SDL2
> +  ];
> +
> +  cmakeFlags = [

Most of them draw in other libraries and I was to lazy which of these we already have and which would need to be packaged. The game does not need these and has the options itself disabled.
