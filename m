From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-bin: init at 6.1.0
Date: Sun, 14 Mar 2021 21:13:42 +0000
Message-ID: <116343.rc593961809@nixpkgs.nixlore.dev>
In-Reply-To: <116343.patch.bec3b30b9ede@nixpkgs.nixlore.dev>
References: <116343@nixpkgs.nixlore.dev> <116343.patch.bec3b30b9ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116343#discussion_r593961809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/onlyoffice-bin/default.nix b/pkgs/applications/office/onlyoffice-bin/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +  #
> +  # into `~/.local/share/fonts/`, otherwise the default template fonts, and
> +  # things like bullet points, will not look as expected.
> +
> +  # TODO: Find out which of these fonts we'd be allowed to distribute along
> +  #       with this package, or how to make this easier for users otherwise.
> +
> +  noto-fonts-cjk = fetchurl {

Please use the noto-fonts-cjk that are already in nixpkgs. https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/noto-fonts/default.nix#L77
