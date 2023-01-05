From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuifimanager: init at 2.3.4
Date: Thu, 05 Jan 2023 01:02:13 +0000
Message-ID: <208023.rc1062007801@nixpkgs.nixlore.dev>
In-Reply-To: <208023.rc1061756490@nixpkgs.nixlore.dev>
References: <208023@nixpkgs.nixlore.dev> <208023.rc1061756490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208023#discussion_r1062007801
X-GitHub-Login: michaelBelsanti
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

You're right, it builds without it. Should this line be removed and ncurses only be referenced in the patch? Or should something be put in its place?
