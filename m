From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] devilutionx: 1.3.0 -> 1.4.0
Date: Sun, 17 Apr 2022 04:09:54 +0000
Message-ID: <169005.rc851699789@nixpkgs.nixlore.dev>
In-Reply-To: <169005.patch.47586fec7e92@nixpkgs.nixlore.dev>
References: <169005@nixpkgs.nixlore.dev> <169005.patch.47586fec7e92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169005#discussion_r851699789
X-GitHub-Login: dtzWill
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

Why are these all disabled? Is it possibly there'll be another user of SDL_audiolib that expects these?

Anyway curious if nothing else, thanks :).
