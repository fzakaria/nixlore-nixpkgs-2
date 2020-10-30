From: "arthus701" <arthus701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.numdifftools: init at 0.9.39
Date: Fri, 30 Oct 2020 18:34:15 +0000
Message-ID: <102151.rc515302961@nixpkgs.nixlore.dev>
In-Reply-To: <102151.rc515121627@nixpkgs.nixlore.dev>
References: <102151@nixpkgs.nixlore.dev> <102151.rc515121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102151#discussion_r515302961
X-GitHub-Login: arthus701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numdifftools/default.nix b/pkgs/development/python-modules/numdifftools/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pbrod";
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    sha256 = "0yp967y2if6ng44azkkvyvf77jj0asm83a3i53wrpqp69ha4qq6w";
> +  };
> +
> +  buildInputs = [ pytest pytestrunner ];

Changed accordingly.
