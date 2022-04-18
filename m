From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.gd4o: init at 1.0a5
Date: Mon, 18 Apr 2022 20:41:13 +0000
Message-ID: <169226.rc852400283@nixpkgs.nixlore.dev>
In-Reply-To: <169226.rc852389781@nixpkgs.nixlore.dev>
References: <169226@nixpkgs.nixlore.dev> <169226.rc852389781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169226#discussion_r852400283
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gd4o/default.nix b/pkgs/development/ocaml-modules/gd4o/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    url = "mirror://sourceforge/gd4o/gd4o/1.0%20Alpha%205/gd4o-1.0a5.tar.gz";
> +    sha256 = "1vbyakz7byvxmqf3hj68rw15b4kb94ppcnhvmjv38rsyg05bc47s";
> +  };
> +
> +  buildInputs = [ ocaml findlib libjpeg libpng ];
> +  propagatedBuildInputs = [ gd zlib freetype ];
> +
> +  createFindlibDestdir = true;

I'd be happy to, but could you explain why?
