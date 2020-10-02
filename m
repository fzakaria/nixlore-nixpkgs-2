From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msglint: init at 1.04
Date: Fri, 02 Oct 2020 13:56:08 +0000
Message-ID: <99319.rc498837471@nixpkgs.nixlore.dev>
In-Reply-To: <99319.rc498828439@nixpkgs.nixlore.dev>
References: <99319@nixpkgs.nixlore.dev> <99319.rc498828439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99319#discussion_r498837471
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/msglint/default.nix b/pkgs/applications/misc/msglint/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  sourceRoot = ".";
> +
> +  src = fetchurl {
> +    url = "https://tools.ietf.org/tools/msglint/msglint-${version}.tar.gz";
> +    sha256 = "1yasj6nijip3z86m526bsssd5vgqrx233azvpz1c0z564wngvzbm";
> +  };
> +
> +  patches = [ ./fixfree.patch ];

IIRC, this fixes potential segfaults for files passed as arguments. But yes, some describing comment would be good.
