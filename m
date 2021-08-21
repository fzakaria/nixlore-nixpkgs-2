From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] staticjinja: 3.0.1 -> 4.1.0, pythonPackages.docopt-ng: init at 0.7.2
Date: Sat, 21 Aug 2021 11:32:36 +0000
Message-ID: <133635.rc693343382@nixpkgs.nixlore.dev>
In-Reply-To: <133635.rc693334756@nixpkgs.nixlore.dev>
References: <133635@nixpkgs.nixlore.dev> <133635.rc693334756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133635#discussion_r693343382
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docopt-ng/default.nix b/pkgs/development/python-modules/docopt-ng/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  pythonImportsCheck = [ "docopt" ];
> +  doCheck = false; # no tests in the package
> +
> +  meta = with lib; {
> +    description = "More-magic command line arguments parser. Now with more maintenance!";
> +    homepage = "https://github.com/bazaar-projects/docopt-ng";

> `Now with more maintenance!`

ironic :)

done
