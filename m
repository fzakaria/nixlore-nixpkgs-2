From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.aioecowitt: init at 2022.7.0
Date: Fri, 29 Jul 2022 20:20:49 +0000
Message-ID: <183781.rc933591765@nixpkgs.nixlore.dev>
In-Reply-To: <183781.patch.6e1e78533565@nixpkgs.nixlore.dev>
References: <183781@nixpkgs.nixlore.dev> <183781.patch.6e1e78533565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183781#discussion_r933591765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meteocalc/default.nix b/pkgs/development/python-modules/meteocalc/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-XfWiQXKJuEIjgNvXPYdGkrMbigVP615jDCC6CUxZfzk=";
> +  };
> +
> +  # Tests are not shipped

https://github.com/malexer/meteocalc/tree/master/tests ?
