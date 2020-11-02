From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.numdifftools: init at 0.9.39
Date: Mon, 02 Nov 2020 09:28:38 +0000
Message-ID: <102151.rc515839844@nixpkgs.nixlore.dev>
In-Reply-To: <102151.rc515119180@nixpkgs.nixlore.dev>
References: <102151@nixpkgs.nixlore.dev> <102151.rc515119180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102151#discussion_r515839844
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/algopy/default.nix b/pkgs/development/python-modules/algopy/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchurl {
> +    url = https://files.pythonhosted.org/packages/1e/44/e22102b72f0eb3118d4a9e4815104515e1996c3695c82047eeede8a41f89/algopy-0.5.7.zip;
> +    sha256 = "1pxphhajk6b6kd0ich6jfwrvjv3rw7vz7dswb2iqz1g3zivgcmb9";
> +  };
> +  propagatedBuildInputs = [ numpy scipy ];
> +
> +  doCheck = false;

Alright, make sure to link the created issues near the `doCheck = false` in a comment, so people touching the nix expression in the future will be informed.
