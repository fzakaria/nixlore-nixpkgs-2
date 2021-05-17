From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonnet: 2.4.0 -> 2.5.2
Date: Mon, 17 May 2021 12:54:51 +0000
Message-ID: <122943.rc633504776@nixpkgs.nixlore.dev>
In-Reply-To: <122943.rc633221130@nixpkgs.nixlore.dev>
References: <122943@nixpkgs.nixlore.dev> <122943.rc633221130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122943#discussion_r633504776
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
> @@ -59,36 +64,44 @@ buildPythonPackage rec {
> [...]
>  
>    buildInputs = [
>      glib
>      mono
> +  ];
> +
> +  checkInputs = [
> +    pytest

Done. Works nicely, much cleaner. Thanks for the suggestion.
