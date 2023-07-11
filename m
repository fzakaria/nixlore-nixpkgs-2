From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Tue, 11 Jul 2023 13:20:49 +0000
Message-ID: <185825.rc1259727836@nixpkgs.nixlore.dev>
In-Reply-To: <185825.rc1235266654@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.rc1235266654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r1259727836
X-GitHub-Login: SuperSandro2000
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

with cross I mean something like ``nix build .#pkgsCross.aarch64-multiplatform.fteqw``
