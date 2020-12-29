From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openbabel: 2.4 -> 3.1.1
Date: Tue, 29 Dec 2020 00:06:20 +0000
Message-ID: <107845.rc549523633@nixpkgs.nixlore.dev>
In-Reply-To: <107845.rc549503569@nixpkgs.nixlore.dev>
References: <107845@nixpkgs.nixlore.dev> <107845.rc549503569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107845#discussion_r549523633
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openbabel-bindings/default.nix b/pkgs/development/python-modules/openbabel-bindings/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +    src = "${openbabel}/lib/python${pythonMajorMinor}/site-packages";
> +    # these env variables are used by the bindings to find libraries
> +    # they need to be included explicitly in your nix-shell for
> +    # some functionality to work (inparticular, pybel).
> +    # see https://openbabel.org/docs/dev/Installation/install.html
> +    BABEL_LIBDIR = "${openbabel}/openbabel/3.1.0";
> +    LD_LIBRARY_PATH = openbabel;
> +  }

ohh, i understand
