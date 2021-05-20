From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Thu, 20 May 2021 12:08:55 +0000
Message-ID: <120479.rc636040797@nixpkgs.nixlore.dev>
In-Reply-To: <120479.r664294984@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.r664294984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r636040797
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim-community/default.nix b/pkgs/applications/video/manim-community/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +  ];
> +
> +  # no tests included with PyPi package. TODO: use github repo as source and
> +  # include tests
> +  doCheck = false;
> +
> +  # provide a new / unique name for everything in bin, in case one wants to have both
> +  # manim-packages installed

We shouldn't divert from upstream. People can create wrappers for themselves or use `nix-shell` if that's an issue.
