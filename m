From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.packaging: add tests, remove unused six
Date: Tue, 29 Mar 2022 23:38:50 +0000
Message-ID: <166303.rc837993357@nixpkgs.nixlore.dev>
In-Reply-To: <166303.rc837988651@nixpkgs.nixlore.dev>
References: <166303@nixpkgs.nixlore.dev> <166303.rc837988651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166303#discussion_r837993357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/packaging/default.nix b/pkgs/development/python-modules/packaging/default.nix
> @@ -2,40 +2,44 @@
> [...]
> +      homepage = "https://github.com/pypa/packaging";
> +      license = with licenses; [ bsd2 asl20 ];
> +      maintainers = with maintainers; [ bennofs ];
> +    };
>    };
> -}
> +in
> +packaging

That we can overwrite it in line 35 otherwise there is an infinite recursion.
