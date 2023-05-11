From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init backgroundremover at 0.2.1
Date: Thu, 11 May 2023 17:24:56 +0000
Message-ID: <231295.rc1191488399@nixpkgs.nixlore.dev>
In-Reply-To: <231295.patch.4e65c7b0a6e0@nixpkgs.nixlore.dev>
References: <231295@nixpkgs.nixlore.dev> <231295.patch.4e65c7b0a6e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231295#discussion_r1191488399
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymatting/default.nix b/pkgs/development/python-modules/pymatting/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-pzUI7wh0mWgx39KE47xjFRoJSE14n9EO3AP0mzFTKsw=";
> +  };
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ numpy pillow numba scipy ];

this after src
