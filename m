From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.traitlets, pythonPackages.traitlets: 5.0.5 -> 4.3.3 (downgrade on Python 3.6 and older)
Date: Fri, 11 Dec 2020 11:57:19 +0000
Message-ID: <106653.rc540896529@nixpkgs.nixlore.dev>
In-Reply-To: <106653.patch.b1d568482dbb@nixpkgs.nixlore.dev>
References: <106653@nixpkgs.nixlore.dev> <106653.patch.b1d568482dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106653#discussion_r540896529
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/traitlets/4.nix b/pkgs/development/python-modules/traitlets/4.nix
> @@ -0,0 +1,36 @@
> [...]
> +    LC_ALL="en_US.UTF-8" py.test
> +  '';
> +
> +  meta = {
> +    description = "Traitlets Python config system";
> +    homepage = "http://ipython.org/";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ fridh ];

please remove me here as maintainer
