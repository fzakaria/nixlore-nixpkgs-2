From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.adafruit* and python3Packages.binho-host-adapter: init at 0.1.6
Date: Sun, 24 Jan 2021 08:38:06 +0000
Message-ID: <110378.rc563258324@nixpkgs.nixlore.dev>
In-Reply-To: <110378.rc562265041@nixpkgs.nixlore.dev>
References: <110378@nixpkgs.nixlore.dev> <110378.rc562265041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110378#discussion_r563258324
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adafruit-platformdetect/default.nix b/pkgs/development/python-modules/adafruit-platformdetect/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "2.27.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0rnmy74rjjcyni5sr8h1djffpj7wngn2wqckl5vknp2smaihp34l";
> +  };
> +
> +  nativeBuildInputs = [ setuptools_scm ];

Thanks, updated.
