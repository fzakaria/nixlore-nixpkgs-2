From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepwave: init at 0.0.11
Date: Mon, 20 Jun 2022 17:33:14 +0000
Message-ID: <178145.rc901884610@nixpkgs.nixlore.dev>
In-Reply-To: <178145.patch.5489715475ab@nixpkgs.nixlore.dev>
References: <178145@nixpkgs.nixlore.dev> <178145.patch.5489715475ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178145#discussion_r901884610
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepwave/default.nix b/pkgs/development/python-modules/deepwave/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  # unable to find ninja although it is available
> +  postPatch = ''
> +    substituteInPlace setup.cfg --replace "ninja" ""
> +  '';
> +
> +  # The source files are compiled at runtime and cached at the
> +  # $HOME/.cache folder, so for the check phase it is needed to
> +  # have a temporary home

Do you mean to complement this one, @Mindavi ?

thanks for the review, and prompt responses!
