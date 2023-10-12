From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-lzlib: init at 0.0.2
Date: Thu, 12 Oct 2023 09:50:29 +0000
Message-ID: <260446.rc1356576974@nixpkgs.nixlore.dev>
In-Reply-To: <260446.rc1355988669@nixpkgs.nixlore.dev>
References: <260446@nixpkgs.nixlore.dev> <260446.rc1355988669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260446#discussion_r1356576974
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-lzlib/package.nix b/pkgs/by-name/gu/guile-lzlib/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  # tests fail on darwin
> +  doCheck = !stdenv.isDarwin;
> +
> +  meta = with lib; {
> +    description = "A GNU Guile library providing bindings to lzlib";
> +    homepage = "https://notabug.org/guile-lzlib/guile-lzlib";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ foo-dogsquared ];

The package is literally [written by them](https://github.com/foo-dogsquared/nix-overlay-guix/blob/master/pkgs/guile/guile-lzlib/default.nix). As most of the other packages are upstreamed, I'd like to know if they'd also like to upstream this one.
