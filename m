From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cmsis-svd: init at 0.4
Date: Tue, 02 Feb 2021 10:47:52 +0000
Message-ID: <111638.rc568503339@nixpkgs.nixlore.dev>
In-Reply-To: <111638.rc568500404@nixpkgs.nixlore.dev>
References: <111638@nixpkgs.nixlore.dev> <111638.rc568500404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111638#discussion_r568503339
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmsis-svd/default.nix b/pkgs/development/python-modules/cmsis-svd/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "posborne";
> +    repo = "${pname}";
> +    rev = "python-${version}";
> +    sha256 = "01f2z01gqgx0risqnbrlaqj49fmly30zbwsf7rr465ggnl2c04r0";
> +  };
> +
> +  preConfigure = "cd python";

Thanks. Fixed.
