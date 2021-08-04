From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Wed, 04 Aug 2021 16:46:21 +0000
Message-ID: <132617.rc682788188@nixpkgs.nixlore.dev>
In-Reply-To: <132617.rc682583757@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev> <132617.rc682583757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#discussion_r682788188
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/minimal.nix b/pkgs/build-support/mkshell/minimal.nix
> @@ -0,0 +1,47 @@
> [...]
> +    echo
> +    echo "This derivation is not meant to be built, aborting";
> +    echo
> +    exit 1
> +  '';
> +
> +  system = builtins.currentSystem;
> +} // attrs)

Oops, I misread and held on to my mistake in the suggestion.
