From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: create sage team
Date: Wed, 18 Nov 2020 20:27:45 +0000
Message-ID: <104083.rc526399285@nixpkgs.nixlore.dev>
In-Reply-To: <104083.rc525660461@nixpkgs.nixlore.dev>
References: <104083@nixpkgs.nixlore.dev> <104083.rc525660461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104083#discussion_r526399285
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sympy/default.nix b/pkgs/development/python-modules/sympy/default.nix
> @@ -31,6 +31,6 @@ buildPythonPackage rec {
>      description = "A Python library for symbolic mathematics";
>      homepage    = "https://www.sympy.org/";
>      license     = licenses.bsd3;
> -    maintainers = with maintainers; [ lovek323 timokau ];
> +    maintainers = with maintainers; [ lovek323 ] + teams.sage.members;

Thanks!
