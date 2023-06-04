From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rye: unstable-2023-04-23 -> 0.6.0
Date: Sun, 04 Jun 2023 08:10:22 +0000
Message-ID: <235615.rc1216373175@nixpkgs.nixlore.dev>
In-Reply-To: <235615.patch.c46274cf4516@nixpkgs.nixlore.dev>
References: <235615@nixpkgs.nixlore.dev> <235615.patch.c46274cf4516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235615#discussion_r1216373175
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
> @@ -9,24 +11,40 @@
> [...]
> +    outputHashes = {
> +      "dialoguer-0.10.4" = "sha256-WDqUKOu7Y0HElpPxf2T8EpzAY3mY8sSn9lf0V0jyAFc=";
> +    };
> +  };
> +
> +  # Remove the patch after the next update: https://github.com/mitsuhiko/rye/pull/275
> +  patches = [ ./offline-licenses.patch ];
> +

This can now be removed as the patch as been merged upstream.
