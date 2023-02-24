From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pytapo: 2.9.2 -> 3.1.6
Date: Fri, 24 Feb 2023 14:10:33 +0000
Message-ID: <217847.rc1117058328@nixpkgs.nixlore.dev>
In-Reply-To: <217847.rc1116338240@nixpkgs.nixlore.dev>
References: <217847@nixpkgs.nixlore.dev> <217847.rc1116338240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217847#discussion_r1117058328
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtp/default.nix b/pkgs/development/python-modules/rtp/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-xUfI8lQD/EhA4NrE4y+KHlie+wwBWkYkDqFLVWKwOzA=";
> +  };
> +
> +  buildInputs = [
> +    mypy
> +    hypothesis
> +  ];

Roget that. Removed mypy from the dependencies with sed, to build the package without it.
