From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 19 Sep 2023 08:05:45 +0000
Message-ID: <249464.rc1329733770@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305967477@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305967477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1329733770
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kikit/solidpython/default.nix b/pkgs/development/python-modules/kikit/solidpython/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    # SolidPython has PrettyTable pinned to a hyper-specific version due to
> +    # some ancient bug with Poetry. They aren't interested in unpinning because
> +    # SolidPython v1 seems to be deprecated in favor of v2:
> +    # https://github.com/SolidCode/SolidPython/issues/207
> +    "PrettyTable"
> +  ];
> +
> +  buildInputs = [

Done!
