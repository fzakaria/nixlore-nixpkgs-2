From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Wed, 17 Mar 2021 18:36:39 +0000
Message-ID: <116067.rc596287551@nixpkgs.nixlore.dev>
In-Reply-To: <116067.rc593439195@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev> <116067.rc593439195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#discussion_r596287551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/empty/default.nix b/pkgs/tools/misc/empty/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      - can be easily invoked directly from shell prompt or script
> +      - does not use TCL, Perl, PHP, Python or anything else as an underlying language
> +      - is written entirely in C
> +      - has small and simple source code
> +      - can easily be ported to almost all UNIX-like systems
> +    '';
> +    maintainers = [ maintainers.djwf ];
> +    priority = 10;

So this program also contains the expect binary which conflicts with expect?
