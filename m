From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiogithubapi: init at 21.8.1
Date: Tue, 14 Sep 2021 09:14:10 +0000
Message-ID: <136937.rc708075526@nixpkgs.nixlore.dev>
In-Reply-To: <136937.rc705073085@nixpkgs.nixlore.dev>
References: <136937@nixpkgs.nixlore.dev> <136937.rc705073085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136937#discussion_r708075526
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiogithubapi/default.nix b/pkgs/development/python-modules/aiogithubapi/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "ludeeus";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1l59bb956gymi2dkgg88mr0nc80wqvw2dv69qf4f1xr3jxy03qa2";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "main" ${version}

We need the the current version in `setup.py`. I updated the `substituteInPlace` to make it clear that's about the version.
