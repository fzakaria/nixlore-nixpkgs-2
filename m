From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Wed, 21 Jun 2023 19:06:40 +0000
Message-ID: <185825.rc1237506872@nixpkgs.nixlore.dev>
In-Reply-To: <185825.rc1235266654@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.rc1235266654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r1237506872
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

@SuperSandro2000 I've tried building it with `nix build` for `aarch64-linux` and it succeeded. I can't test on anything but `x86_64-linux`, but it does build there at least. I'm unable to run it, but I also don't know the requirements for running an x11 OpenGL application from a foreign architecture.
