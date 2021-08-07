From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.loca: init at 2.0.1
Date: Sat, 07 Aug 2021 03:20:18 +0000
Message-ID: <132863.rc684576147@nixpkgs.nixlore.dev>
In-Reply-To: <132863.rc684573120@nixpkgs.nixlore.dev>
References: <132863@nixpkgs.nixlore.dev> <132863.rc684573120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132863#discussion_r684576147
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/loca/default.nix b/pkgs/development/python-modules/loca/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  doCheck = false; # all checks are static analyses
> +  pythonImportsCheck = [ "loca" ];
> +
> +  meta = with lib; {
> +    description = "Local locations";
> +    homepage = "https://pypi.org/project/loca";

I am actually the upstream maintainer, and the sr.ht project cover implementations in multiple language; the README might change to a meta repository some time in the future.  The PyPI link on the other hand will always have the relevant information, plus some metadata extracted from the wheel.
