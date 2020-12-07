From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add patiencediff python library
Date: Mon, 07 Dec 2020 17:51:58 +0000
Message-ID: <106100.rc537706555@nixpkgs.nixlore.dev>
In-Reply-To: <106100.patch.60651e35e4e3@nixpkgs.nixlore.dev>
References: <106100@nixpkgs.nixlore.dev> <106100.patch.60651e35e4e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106100#discussion_r537706555
X-GitHub-Login: nyanloutre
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

Could you add the license and a maintainer ?
