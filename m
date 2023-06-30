From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Fri, 30 Jun 2023 15:24:58 +0000
Message-ID: <239969.rc1247994726@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1246523659@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1246523659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1247994726
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -90,6 +173,6 @@ buildPythonPackage rec {
>      description = "SciPy (pronounced 'Sigh Pie') is open-source software for mathematics, science, and engineering";
>      homepage = "https://www.scipy.org/";
>      license = licenses.bsd3;
> -    maintainers = [ maintainers.fridh ];
> +    maintainers = [ maintainers.fridh maintainers.doronbehar ];

Yep, often busy, but I do want to remain maintainer of this package to ensure we don't do weird things in here.
