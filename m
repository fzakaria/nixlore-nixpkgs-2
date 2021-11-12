From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiohttp: 3.7.4.post0 -> 3.8.0
Date: Fri, 12 Nov 2021 10:00:43 +0000
Message-ID: <145602.rc748121933@nixpkgs.nixlore.dev>
In-Reply-To: <145602.patch.15e7302a9a49@nixpkgs.nixlore.dev>
References: <145602@nixpkgs.nixlore.dev> <145602.patch.15e7302a9a49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145602#discussion_r748121933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -3,15 +3,22 @@
>  , buildPythonPackage
>  , fetchPypi
>  , pythonOlder
> -, async-timeout
> +# install_requires

I am not a fan of those comments. They don't really add anything and if requirements change they can get out of date quite easily. If you want to keep them, we can keep them though.
