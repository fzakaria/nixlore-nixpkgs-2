From: "gmfawcett" <gmfawcett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] candle: write user settings to ~/.config/candle, not ${candle}/bin
Date: Wed, 01 Sep 2021 16:40:29 +0000
Message-ID: <134605.rc700386374@nixpkgs.nixlore.dev>
In-Reply-To: <134605.rc699267834@nixpkgs.nixlore.dev>
References: <134605@nixpkgs.nixlore.dev> <134605.rc699267834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134605#discussion_r700386374
X-GitHub-Login: gmfawcett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/candle/default.nix b/pkgs/applications/misc/candle/default.nix
> @@ -5,12 +5,14 @@ mkDerivation rec {
> [...]
> -    rev    = "v${version}";
> +    owner = "Denvi";
> +    repo = "Candle";
> +    rev = "v${version}";
>      sha256 = "1gpx08gdz8awbsj6lsczwgffp19z3q0r2fvm72a73qd9az29pmm0";
>    };
>  
> +  patches = [ ./candle-settings.diff ];

@aanderse Sure.  Please forgive the newbie questions that follow -- I don't spend much time in Github PR Land. :) 
I don't think I can rebase a PR (can I?), so did you want me to git-revert my changes, and then make the new commits you indicated?  Or something else -- e.g., should each of the three changes be in its own separate PR?
