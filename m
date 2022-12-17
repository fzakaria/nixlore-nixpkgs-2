From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.quadprog: init at 0.1.11
Date: Sat, 17 Dec 2022 09:19:02 +0000
Message-ID: <206316.rc1051374386@nixpkgs.nixlore.dev>
In-Reply-To: <206316.patch.ab742f9d08cb@nixpkgs.nixlore.dev>
References: <206316@nixpkgs.nixlore.dev> <206316.patch.ab742f9d08cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206316#discussion_r1051374386
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quadprog/default.nix b/pkgs/development/python-modules/quadprog/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-jjIPn38UZhQeMX5hc26BCHIOatuuU/nWlg9ybv73iNk=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    numpy
> +  ];
> +

The upstream repo contains [tests](https://github.com/quadprog/quadprog/tree/master/tests). If possible, the tests should be executed.

Please add `pythonImportsCheck`.
