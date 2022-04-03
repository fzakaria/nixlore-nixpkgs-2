From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: init at 2.2.8
Date: Sun, 03 Apr 2022 00:15:00 +0000
Message-ID: <105087.rc841133659@nixpkgs.nixlore.dev>
In-Reply-To: <105087.rc739875256@nixpkgs.nixlore.dev>
References: <105087@nixpkgs.nixlore.dev> <105087.rc739875256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105087#discussion_r841133659
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    openmpt123
> +    SDL2
> +    SDL2_mixer
> +    zlib
> +  ];
> +
> +  cmakeFlags = [
> +    "-DSRB2_ASSET_DIRECTORY=/build/source/assets"

```suggestion
    "-DSRB2_ASSET_DIRECTORY=${src}/assets"
```
