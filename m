From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Tue, 27 Oct 2020 15:50:20 +0000
Message-ID: <101796.rc512811166@nixpkgs.nixlore.dev>
In-Reply-To: <101796.patch.99d0610e03f0@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev> <101796.patch.99d0610e03f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#discussion_r512811166
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gfm/default.nix b/pkgs/applications/science/math/gfm/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "gfm";
> +  version = "1.08";
> +  src = fetchurl {
> +    url = "mirror://sourceforge/tilp/${pname}-${version}.tar.bz2";
> +    sha256 = "0zq1a9mm54zr18dz2mqh79w1a126xwqz6dcrpjlbd1pnmg01l0q9";
> +  };
> +
> +  patches = [

Actually you can omit [ ] around `(fetchpatch ...)` in case of single patch.
