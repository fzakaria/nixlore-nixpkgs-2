From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.flask-autoindex: mark as broken
Date: Sat, 25 Feb 2023 08:25:17 +0000
Message-ID: <218001.rc1117887653@nixpkgs.nixlore.dev>
In-Reply-To: <218001.rc1117287483@nixpkgs.nixlore.dev>
References: <218001@nixpkgs.nixlore.dev> <218001.rc1117287483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218001#discussion_r1117887653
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

Okay, thanks for the reference. In that case it all looks good to me :)
