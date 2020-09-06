From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpile: 1.0.0rc2 -> 1.0.0rc6
Date: Sun, 06 Sep 2020 17:23:31 +0000
Message-ID: <97274.rc484094413@nixpkgs.nixlore.dev>
In-Reply-To: <97274@nixpkgs.nixlore.dev>
References: <97274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97274#discussion_r484094413
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgsize/default.nix b/pkgs/development/python-modules/imgsize/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    format = "wheel";
> +    sha256 = "03z0rq0yvgiwy7qaz0sdp0gndrbs0vl9gdxy8qb2a141aapn5dgk";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Pure Python image size library";
> +    homepage = "https://github.com/ojii/imgsize";
> +    license = with licenses; [ bsd3 ];

please add yourself as a maintainer
