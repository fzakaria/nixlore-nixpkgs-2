From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beautifulsoup4: fix cross
Date: Mon, 24 Apr 2023 02:39:56 +0000
Message-ID: <226121.rc1174729614@nixpkgs.nixlore.dev>
In-Reply-To: <226121.rc1167270695@nixpkgs.nixlore.dev>
References: <226121@nixpkgs.nixlore.dev> <226121.rc1167270695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226121#discussion_r1174729614
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beautifulsoup4/default.nix b/pkgs/development/python-modules/beautifulsoup4/default.nix
> @@ -25,7 +25,7 @@ buildPythonPackage rec {
>    };
>  
>    nativeBuildInputs = [
> -    sphinxHook
> +    python.pythonForBuild.pkgs.sphinxHook

*sigh*
