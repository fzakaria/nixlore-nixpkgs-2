From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Wed, 03 Aug 2022 21:31:39 +0000
Message-ID: <183099.rc937155731@nixpkgs.nixlore.dev>
In-Reply-To: <183099.patch.beeffa2453ec@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.patch.beeffa2453ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r937155731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hexdump/default.nix b/pkgs/development/python-modules/hexdump/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-14GkOwwWrOP5Nmqt5z6K06e9UTfVjwtFqy0/VIdvINs=";
> +    extension = "zip";
> +  };
> +
> +  # the source zip has no prefix, so everything gets unpacked to /build otherwise

Can we workaround this with ``stripRoot = false``?
