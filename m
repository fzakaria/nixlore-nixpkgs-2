From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiogithubapi: init at 21.8.1
Date: Thu, 09 Sep 2021 07:44:05 +0000
Message-ID: <136937.rc705073085@nixpkgs.nixlore.dev>
In-Reply-To: <136937.patch.92a5311c1788@nixpkgs.nixlore.dev>
References: <136937@nixpkgs.nixlore.dev> <136937.patch.92a5311c1788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136937#discussion_r705073085
X-GitHub-Login: samuela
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

Why is this necessary? I think this deserves an explanation in a comment.
