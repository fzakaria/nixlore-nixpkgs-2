From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volantes-cursors: init at 2022-08-27
Date: Sat, 11 Feb 2023 01:11:43 +0000
Message-ID: <210309.rc1103463409@nixpkgs.nixlore.dev>
In-Reply-To: <210309.rc1101855833@nixpkgs.nixlore.dev>
References: <210309@nixpkgs.nixlore.dev> <210309.rc1101855833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210309#discussion_r1103463409
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/volantes-cursors/default.nix b/pkgs/data/icons/volantes-cursors/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "b13a4bbf6bd1d7e85fadf7f2ecc44acc198f8d01";
> +    hash = "sha256-vJe1S+YHrUBwJSwt2+InTu5ho2FOtz7FjDxu0BIA1Js=";
> +  };
> +
> +  nativeBuildInputs = [ inkscape xcursorgen ];
> +
> +  buildPhase = ''
> +    make build

Sounds good to me, just curious if you have a link to where it is defined in nixpkgs? Can't seem to find it or any docs on it.
