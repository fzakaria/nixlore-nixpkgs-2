From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Fri, 12 Nov 2021 17:25:13 +0000
Message-ID: <142153.rc748462099@nixpkgs.nixlore.dev>
In-Reply-To: <142153.patch.4f163ad30795@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev> <142153.patch.4f163ad30795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#discussion_r748462099
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/falcon/default.nix b/pkgs/development/python-modules/falcon/default.nix
> @@ -27,26 +38,33 @@ buildPythonPackage rec {
> [...]
> +    gunicorn
> +    hypercorn
> +    uvicorn
>    ];
>  
>    disabledTestPaths = [
> -    # missing optional nuts package
> +    # nuts not packaged

What is wrong with the old comment?
