From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slpp: init at 1.2.3
Date: Sat, 07 Oct 2023 08:10:59 +0000
Message-ID: <257442.rc1349484645@nixpkgs.nixlore.dev>
In-Reply-To: <257442.rc1349431423@nixpkgs.nixlore.dev>
References: <257442@nixpkgs.nixlore.dev> <257442.rc1349431423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257442#discussion_r1349484645
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slpp/default.nix b/pkgs/development/python-modules/slpp/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  propagatedBuildInputs = [
> +    six
> +  ];
> +
> +  pythonImportsCheck = [
> +    "slpp"
> +  ];
> +

They don't have any tests packaged in the PyPI archive, though.
