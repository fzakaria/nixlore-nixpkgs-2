From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ytmdl: init at 2021.05.26
Date: Wed, 16 Jun 2021 16:42:56 +0000
Message-ID: <127000.rc652865014@nixpkgs.nixlore.dev>
In-Reply-To: <127000.patch.484e29479e90@nixpkgs.nixlore.dev>
References: <127000@nixpkgs.nixlore.dev> <127000.patch.484e29479e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127000#discussion_r652865014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/itunespy/default.nix b/pkgs/development/python-modules/itunespy/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    owner = "sleepyfran";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0yc3az5531qs8nbcw4rhgrszwczgy4bikfwfar7xb2044360sslw";
> +  };
> +
> +  propagatedBuildInputs = [ requests pycountry mypy ];
> +

checkInputs and pythonImportsChecks?
