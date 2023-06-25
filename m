From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Sun, 25 Jun 2023 09:17:41 +0000
Message-ID: <185825.rc1241106467@nixpkgs.nixlore.dev>
In-Reply-To: <185825.rc1235266654@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.rc1235266654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r1241106467
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    buildFlags = [ "qcc-rel" ];
> +
> +    buildInputs = [
> +      zlib
> +    ];
> +
> +    description = "User friendly QuakeC compiler";
> +  } // attrs);

(clarification: i meant building with `nix build #packages.aarch64-linux.fteqw`, not building _on_ `aarch64-linux`)
