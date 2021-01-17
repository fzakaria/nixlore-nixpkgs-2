From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openbabel: 2.4 -> 3.1.1
Date: Sun, 17 Jan 2021 23:12:19 +0000
Message-ID: <107845.rc559253614@nixpkgs.nixlore.dev>
In-Reply-To: <107845.patch.a8bb8fcab274@nixpkgs.nixlore.dev>
References: <107845@nixpkgs.nixlore.dev> <107845.patch.a8bb8fcab274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107845#discussion_r559253614
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openbabel-bindings/default.nix b/pkgs/development/python-modules/openbabel-bindings/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    LD_LIBRARY_PATH = "$LD_LIBRARY_PATH:${openbabel}/lib";
> +
> +    meta = with lib; {
> +      homepage = "http://openbabel.org/wiki/Main_Page";
> +      description = "Python bindings for openbabel";
> +      license = licenses.gpl2Plus;
> +      maintainers = with maintainers; [ danielbarter ];
> +    };

I think your editor is configured incorrect or does not pickup the editor config. Intonations need to be 2 spaces.
