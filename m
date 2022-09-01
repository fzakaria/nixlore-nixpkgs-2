From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Thu, 01 Sep 2022 21:42:13 +0000
Message-ID: <169797.rc961125369@nixpkgs.nixlore.dev>
In-Reply-To: <169797.rc961058679@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev> <169797.rc961058679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#discussion_r961125369
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/weblate/default.nix b/pkgs/servers/web-apps/weblate/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "WeblateOrg";
> +    repo = "weblate";
> +    rev = "weblate-4.14";
> +    sha256 = "sha256-PsFYL/yKu90QQ0/XdbVFHY1uTU/6H+YfitqFb6Ic4E8=";
> +  };
> +  pyproject = ./pyproject.toml;
> +  poetrylock = ./poetry.lock;

I never tried it, but I'd like to, yes. Could imagine upstream not to be very willing to change their build system / maintain a second one though.
