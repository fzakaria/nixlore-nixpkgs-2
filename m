From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] perlPackages.Mojolicious: 8.71 -> 9.10
Date: Sun, 07 Mar 2021 06:30:10 +0000
Message-ID: <114065.rc588981050@nixpkgs.nixlore.dev>
In-Reply-To: <114065.rc588954882@nixpkgs.nixlore.dev>
References: <114065@nixpkgs.nixlore.dev> <114065.rc588954882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114065#discussion_r588981050
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -13711,16 +13711,36 @@ let
> [...]
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/J/JB/JBERGER/Mojo-IOLoop-Delay-8.76.tar.gz";
> +      sha256 = "1vd9s1r82wfxh8y1g2ninsyvzkawx7n6ncll8lhdj89p91hw1jwf";
> +    };
> +    buildInputs = [ ModuleBuildTiny ];
> +    propagatedBuildInputs = [ Mojolicious ];
> +    meta = {
> +      description = "(DISCOURAGED) Promises/A+ and flow-control helpers";

Thanks, added.
