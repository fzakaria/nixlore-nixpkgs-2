From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape-extensions.applytransforms: 0.0.0+unstable=2021-05-11
Date: Fri, 25 Jun 2021 08:52:49 +0000
Message-ID: <128037.rc658603501@nixpkgs.nixlore.dev>
In-Reply-To: <128037.patch.a5252d1f003d@nixpkgs.nixlore.dev>
References: <128037@nixpkgs.nixlore.dev> <128037.patch.a5252d1f003d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128037#discussion_r658603501
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -71,6 +72,15 @@ stdenv.mkDerivation rec {
>        # e.g., those from the "Effects" menu.
>        python3 = "${python3Env}/bin/python";
>      })
> +
> +    # Fix parsing paths by Python extensions.
> +    # https://gitlab.com/inkscape/extensions/-/merge_requests/342

Nice
