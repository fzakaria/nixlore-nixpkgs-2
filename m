From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Fri, 25 Aug 2023 17:46:05 +0000
Message-ID: <249464.rc1305966734@nixpkgs.nixlore.dev>
In-Reply-To: <249464@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1305966734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kikit/shapely/default.nix b/pkgs/development/python-modules/kikit/shapely/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  '';
> +
> +  disabledTests = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +    # FIXME(lf-): these logging tests are broken, which is definitely our
> +    # fault. I've tried figuring out the cause and failed.
> +    #
> +    # It is apparently some sandbox or no-sandbox related thing on macOS only
> +    # though.

This does not explain the error, so I am not even sure if it is our fault.
