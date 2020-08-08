From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.8-hdlparse: Init at 1.0.4
Date: Sat, 08 Aug 2020 20:35:28 +0000
Message-ID: <94961.rc467501988@nixpkgs.nixlore.dev>
In-Reply-To: <94961.patch.5379f74b4c35@nixpkgs.nixlore.dev>
References: <94961@nixpkgs.nixlore.dev> <94961.patch.5379f74b4c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94961#discussion_r467501988
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdlparse/default.nix b/pkgs/development/python-modules/hdlparse/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +		inherit pname version;
> +		sha256 = "fb6230ed1e7a04a8f82f8d3fb59791d0751ae35e5b8e58dbbf2cbcf100d0d0f2";
> +	};
> +
> +#This module does not contain any tests.
> +	doCheck = false;
> +	meta = with stdenv.lib; {
> +		homepage = https://kevinpt.github.io/hdlparse/;

rfc 45
```suggestion
		homepage = "https://kevinpt.github.io/hdlparse/";
```
