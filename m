From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjwt: init at 1.12.1
Date: Fri, 26 Feb 2021 13:26:32 +0000
Message-ID: <114459.rc583636358@nixpkgs.nixlore.dev>
In-Reply-To: <114459.patch.dcd95747df6e@nixpkgs.nixlore.dev>
References: <114459@nixpkgs.nixlore.dev> <114459.patch.dcd95747df6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114459#discussion_r583636358
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjwt/default.nix b/pkgs/development/libraries/libjwt/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  buildInputs = [ jansson openssl ];
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/benmcollins/libjwt";
> +    description = "JWT C Library";
> +    license = licenses.mpl20;
> +    platforms = platforms.all;

Please add yourself as a maintainer the file https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix as a separate commit with the commit message `maintainers: add pnotequalnp` and add yourself as a maintainer of this library.
