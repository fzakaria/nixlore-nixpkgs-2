From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.adafruit* and python3Packages.binho-host-adapter: init at 0.1.6
Date: Sun, 24 Jan 2021 08:38:09 +0000
Message-ID: <110378.rc563258326@nixpkgs.nixlore.dev>
In-Reply-To: <110378.rc562265107@nixpkgs.nixlore.dev>
References: <110378@nixpkgs.nixlore.dev> <110378.rc562265107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110378#discussion_r563258326
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adafruit-pureio/default.nix b/pkgs/development/python-modules/adafruit-pureio/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "Adafruit_PureIO";
> +    inherit version;
> +    sha256 = "1mfa6sfz7qwgajz3lqw0s69ivvwbwvblwkjzbrwdrxjbma4jaw66";
> +  };
> +
> +  nativeBuildInputs = [ setuptools_scm ];

Updated
