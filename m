From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.soco: fixup and adopt
Date: Wed, 09 Dec 2020 04:22:25 +0000
Message-ID: <106405.rc538995276@nixpkgs.nixlore.dev>
In-Reply-To: <106405.patch.13b73ddeb0e9@nixpkgs.nixlore.dev>
References: <106405@nixpkgs.nixlore.dev> <106405.patch.13b73ddeb0e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106405#discussion_r538995276
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soco/default.nix b/pkgs/development/python-modules/soco/default.nix
> @@ -1,29 +1,54 @@
> [...]
> +    owner = "SoCo";
> +    repo = "SoCo";
> +    rev = "v${version}";
> +    sha256 = "0p87aw7wxgdjz0m0nqqcfvbn24hlbq1hh1zxdq2c0k2jcbmaj8zc";
>    };
>  
> +  # N.B. These should probably be removed on the next release, assuming by then
> +  # their versions have caught up with nixpkgs.

Their pinning doesn't seem very well maintained, so I wouldn't count on that.
