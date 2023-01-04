From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuifimanager: init at 2.3.4
Date: Wed, 04 Jan 2023 18:07:33 +0000
Message-ID: <208023.rc1061756490@nixpkgs.nixlore.dev>
In-Reply-To: <208023@nixpkgs.nixlore.dev>
References: <208023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208023#discussion_r1061756490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uni-curses/default.nix b/pkgs/development/python-modules/uni-curses/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "Uni-Curses";
> +    sha256 = "sha256-Anz5YMZULdMhZ802T3tj9LOcBZZfUML1fPOJbC47nVA=";
> +  };
> +
> +  buildInputs = [ ncurses ];

Does the program link against ncurses? If it is only used in postPatch then this line does nothing
