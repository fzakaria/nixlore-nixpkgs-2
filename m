From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Tue, 29 Nov 2022 04:49:08 +0000
Message-ID: <203433.rc1034296297@nixpkgs.nixlore.dev>
In-Reply-To: <203433.rc1034195160@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev> <203433.rc1034195160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#discussion_r1034296297
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/media-types/default.nix b/pkgs/data/misc/media-types/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    install -D -m0444 debian/changelog $out/share/doc/media-types/changelog
> +    install -D -m0444 debian/copyright $out/share/doc/media-types/copyright
> +
> +    # Add missing mime-types
> +    sed -i $out/etc/mime.types \
> +      -e '/^application\/x-wais-source\t\t\tsrc$/aapplication\/x-web-app-manifest+json\t\twebapp' \
> +      -e '/^text\/vnd.net2phone.commcenter.command\t\tccc$/atext\/vnd.rim.location.xloc\t\t\txloc' \
> +      -e 's/^text\/xml$/text\/xml\t\t\t\t\txsd rng/'

Eh, deleted.
