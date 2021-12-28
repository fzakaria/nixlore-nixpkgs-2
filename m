From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python39Packages.argh: fix tests
Date: Tue, 28 Dec 2021 06:25:01 +0000
Message-ID: <152383.rc775744231@nixpkgs.nixlore.dev>
In-Reply-To: <152383.patch.c3928d527cc4@nixpkgs.nixlore.dev>
References: <152383@nixpkgs.nixlore.dev> <152383.patch.c3928d527cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152383#discussion_r775744231
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argh/default.nix b/pkgs/development/python-modules/argh/default.nix
> @@ -29,6 +30,7 @@ buildPythonPackage rec {
>      description = "An unobtrusive argparse wrapper with natural syntax";
>      license = licenses.lgpl2;
>      maintainers = with maintainers; [ domenkozar ];
> +    broken = pythonAtLeast "3.9"; # https://github.com/neithere/argh/issues/148

not use the `disabled = pythonAtLeast "3.9";`?
