From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linthesia: init at 0.8.0
Date: Sun, 06 Feb 2022 16:06:12 +0000
Message-ID: <157455.rc800200066@nixpkgs.nixlore.dev>
In-Reply-To: <157455.patch.202f13c7b076@nixpkgs.nixlore.dev>
References: <157455@nixpkgs.nixlore.dev> <157455.patch.202f13c7b076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157455#discussion_r800200066
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/linthesia/default.nix b/pkgs/games/linthesia/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "unstable-2022-01-31";
> +
> +  src = fetchFromGitHub {
> +    owner = "linthesia";
> +    repo = "linthesia";
> +    rev = "11669e355c72fefefb2b3adee31e821dc4c4c9ce";
> +    sha256 = "sha256-FmzQjd9rR9NS8za/kgdCACaEqk2J5KpYrjInC0q9Ep4=";
> +  };

There's been a release in the meantime.  Perhaps use that instead?  https://github.com/linthesia/linthesia/releases/tag/0.8.0
