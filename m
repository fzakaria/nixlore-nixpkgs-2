From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python39Packages.fontmake: init at 3.3.0
Date: Thu, 28 Apr 2022 23:14:57 +0000
Message-ID: <170618.rc861373945@nixpkgs.nixlore.dev>
In-Reply-To: <170618.rc860940958@nixpkgs.nixlore.dev>
References: <170618@nixpkgs.nixlore.dev> <170618.rc860940958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170618#discussion_r861373945
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fonttools/default.nix b/pkgs/development/python-modules/fonttools/default.nix
> @@ -13,21 +13,25 @@
> [...]
>      repo   = pname;
>      rev    = version;
> -    sha256 = "1y9f071bdl66rsx42j16j5v53h85xra5qlg860rz3m054s2rmin9";
> +    sha256 = "MUIZGnYwlfTat9655AOYgK5r6AvHj/xXghUvOZR8HIM=";
>    };
>  
> +  nativeBuildInputs = [ setuptools-scm ];
> +  pythonImportsCheck = [ "fontTools" ];

Out of interest, are these conventions documented anywhere?
