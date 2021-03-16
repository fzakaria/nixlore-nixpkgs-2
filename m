From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.brother: 0.2.1 -> 0.2.2
Date: Tue, 16 Mar 2021 11:59:04 +0000
Message-ID: <116505.rc595101992@nixpkgs.nixlore.dev>
In-Reply-To: <116505.rc594972088@nixpkgs.nixlore.dev>
References: <116505@nixpkgs.nixlore.dev> <116505.rc594972088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116505#discussion_r595101992
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-error-for-skips/default.nix b/pkgs/development/python-modules/pytest-error-for-skips/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jankatins";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "04i4jd3bg4lgn2jfh0a0dzg3ml9b2bjv2ndia6b64w96r3r4p3qr";
> +  };
> +
> +  propagatedBuildInputs = [ pytest ];

Changed, thanks.
