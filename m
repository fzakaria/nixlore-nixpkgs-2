From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Mon, 17 Oct 2022 07:45:02 +0000
Message-ID: <133537.rc996712941@nixpkgs.nixlore.dev>
In-Reply-To: <133537.patch.075d11213142@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.patch.075d11213142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r996712941
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/foomatic-db-nonfree/default.nix b/pkgs/misc/cups/drivers/foomatic-db-nonfree/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    ./make_configure
> +  '';
> +
> +  # make ppd files available to cups,
> +  # use a package-specific subdirectory to avoid
> +  # conflicts with other ppd-containing packages
> +  postInstall = ''
> +    [[ -d "${placeholder "out"}/share/foomatic/db/source/PPD" ]]

Same here.
