From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pyxdg: 0.26 -> 0.27
Date: Fri, 27 Nov 2020 10:51:36 +0000
Message-ID: <101045.rc531527440@nixpkgs.nixlore.dev>
In-Reply-To: <101045.patch.40389df3d223@nixpkgs.nixlore.dev>
References: <101045@nixpkgs.nixlore.dev> <101045.patch.40389df3d223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101045#discussion_r531527440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxdg/default.nix b/pkgs/development/python-modules/pyxdg/default.nix
> @@ -1,30 +1,24 @@
> [...]
> +    domain = "gitlab.freedesktop.org";
> +    owner = "xdg";
> +    repo = pname;
> +    rev = "rel-${version}";
> +    sha256 = "1dg826vrc7ifkk4lnf648h61cqfamaqmngkn9hgmxnf9gqmkbn0k";
>    };
>  
> -  # error: invalid command 'test'

Can you please add a comment here with something like ``# tests fail on NixOS``?
