From: "wildsebastian" <wildsebastian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add patiencediff python library
Date: Mon, 07 Dec 2020 19:59:16 +0000
Message-ID: <106100.rc537791823@nixpkgs.nixlore.dev>
In-Reply-To: <106100.rc537706555@nixpkgs.nixlore.dev>
References: <106100@nixpkgs.nixlore.dev> <106100.rc537706555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106100#discussion_r537791823
X-GitHub-Login: wildsebastian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patiencediff/default.nix b/pkgs/development/python-modules/patiencediff/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  # too complicated to setup
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "This package contains the implementation of the patiencediff algorithm";
> +    homepage = "https://www.breezy-vcs.org/";
> +  };

I hope it is fine that I added myself as maintainer. I did not want to push it to someone else.
