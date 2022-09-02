From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Fri, 02 Sep 2022 03:24:09 +0000
Message-ID: <169797.rc961254543@nixpkgs.nixlore.dev>
In-Reply-To: <169797.rc961058679@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev> <169797.rc961058679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#discussion_r961254543
X-GitHub-Login: jtojnar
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

Maybe open an issue explaining the needs for lock files first?
