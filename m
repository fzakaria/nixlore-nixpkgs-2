From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rsactftool: init at unstable-2022-07-28
Date: Sat, 06 Aug 2022 18:35:23 +0000
Message-ID: <184550.rc939559848@nixpkgs.nixlore.dev>
In-Reply-To: <184550.patch.e388cd384421@nixpkgs.nixlore.dev>
References: <184550@nixpkgs.nixlore.dev> <184550.patch.e388cd384421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184550#discussion_r939559848
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/egcd/default.nix b/pkgs/development/python-modules/egcd/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lapets";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "I6bjW4TJIXsLvw12DB8oPpM+jSg02l/Lw7FAFu5/wWE=";
> +  };
> +
> +  format = "pyproject";

please move this to the top, below`version`
