From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dyndnsc: 0.5.1 -> 0.6.1
Date: Fri, 23 Apr 2021 21:18:36 +0000
Message-ID: <120447.rc619500851@nixpkgs.nixlore.dev>
In-Reply-To: <120447.patch.932ec5518e85@nixpkgs.nixlore.dev>
References: <120447@nixpkgs.nixlore.dev> <120447.patch.932ec5518e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120447#discussion_r619500851
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-console-scripts/default.nix b/pkgs/development/python-modules/pytest-console-scripts/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    # Handle easy_install missing during tests.
> +    (fetchpatch {
> +      url = "https://github.com/kvas-it/pytest-console-scripts/commit/d7dbca3ee48bd980f8213b77db16256e753740cb.patch";
> +      sha256 = "sha256-EcKucRSQpWbYw6oV4cFOYMCiOaYAGyAq8lfS89R06g8=";
> +    })
> +  ];
> +  postPatch = ''
> +    # TODO: should we upstream this one?

yes
