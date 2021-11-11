From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.jedi-lanugage-server: init at 0.34.8
Date: Thu, 11 Nov 2021 06:43:46 +0000
Message-ID: <145372.rc747241176@nixpkgs.nixlore.dev>
In-Reply-To: <145372.rc746917672@nixpkgs.nixlore.dev>
References: <145372@nixpkgs.nixlore.dev> <145372.rc746917672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145372#discussion_r747241176
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jedi-language-server/default.nix b/pkgs/development/python-modules/jedi-language-server/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +let
> +  pname = "jedi-language-server";
> +  version = "0.34.8";
> +
> +  # Tests are not included in the pypi tarball. Installing from the github src
> +  # is not possible because there is no setup.py there - upstream uses `poetry
> +  # publish` to publish their package to pypi.

> this can also be accomplished with `format = "pyproject";`
> 
> I would just use the github source.

That worked, thanks!
