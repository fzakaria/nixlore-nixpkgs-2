From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beautifulsoup4: fix cross
Date: Mon, 24 Apr 2023 10:50:55 +0000
Message-ID: <226121.rc1175114400@nixpkgs.nixlore.dev>
In-Reply-To: <226121.rc1167270695@nixpkgs.nixlore.dev>
References: <226121@nixpkgs.nixlore.dev> <226121.rc1167270695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226121#discussion_r1175114400
X-GitHub-Login: Artturin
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

we can still merge this but with a comment or a mention in the commit msg to 24dd69bac00c0b5c1c16ad0fa3e32ca0d39bd60c

oh i already did add that
