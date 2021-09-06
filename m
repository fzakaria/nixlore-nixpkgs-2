From: "heph2" <heph2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CursesUIGrid: init at 0.15
Date: Mon, 06 Sep 2021 14:37:26 +0000
Message-ID: <136664.rc702946260@nixpkgs.nixlore.dev>
In-Reply-To: <136664.rc702924538@nixpkgs.nixlore.dev>
References: <136664@nixpkgs.nixlore.dev> <136664.rc702924538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136664#discussion_r702946260
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -4657,6 +4657,20 @@ let
> [...]
> +  CursesUIGrid = buildPerlPackage {
> +    pname = "Curses-UI-Grid";
> +    version = "0.15";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/A/AD/ADRIANWIT/Curses-UI-Grid-0.15.tar.gz";
> +      sha256 = "0820ca4a9fb949ba8faf97af574018baeffb694e980c5087bb6522aa70b9dbec";
> +    };
> +    propagatedBuildInputs = with perlPackages; [ CursesUI TestPod TestPodCoverage ];

You're right, i forgot to change it from when i test it :D
Gonna fix this
