From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.validphys2: add missing dependencies
Date: Tue, 07 Jun 2022 19:52:17 +0000
Message-ID: <176734.rc891651995@nixpkgs.nixlore.dev>
In-Reply-To: <176734.rc891535664@nixpkgs.nixlore.dev>
References: <176734@nixpkgs.nixlore.dev> <176734.rc891535664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176734#discussion_r891651995
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/validphys2/default.nix b/pkgs/development/python-modules/validphys2/default.nix
> @@ -21,10 +27,19 @@ buildPythonPackage rec {
> [...]
>      reportengine
> +    requests
> +    seaborn
> +    validobj
>    ];
>  
> +  passthru.optional-dependencies = {
> +    complete = [ pandoc ];

Fair enough, removed
