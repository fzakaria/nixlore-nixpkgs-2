From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.flask-autoindex: mark as broken
Date: Fri, 24 Feb 2023 16:38:02 +0000
Message-ID: <218001.rc1117287483@nixpkgs.nixlore.dev>
In-Reply-To: <218001.patch.c7708e48490f@nixpkgs.nixlore.dev>
References: <218001@nixpkgs.nixlore.dev> <218001.patch.c7708e48490f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218001#discussion_r1117287483
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-autoindex/default.nix b/pkgs/development/python-modules/flask-autoindex/default.nix
> @@ -1,28 +1,38 @@
> [...]
> -, pathlib
> +, pythonOlder
> +, unittestCheckHook
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "Flask-AutoIndex";
> +  pname = "flask-autoindex";

I think it would be better to stick to the PyPI name since that is probably what people looking for the package would expect. Do we have a policy to normalize the names of python modules?
