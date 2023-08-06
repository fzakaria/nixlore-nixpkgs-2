From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screentest: init at unstable-2021-05-10
Date: Sun, 06 Aug 2023 20:11:26 +0000
Message-ID: <244757.rc1285257789@nixpkgs.nixlore.dev>
In-Reply-To: <244757.rc1277940690@nixpkgs.nixlore.dev>
References: <244757@nixpkgs.nixlore.dev> <244757.rc1277940690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244757#discussion_r1285257789
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/screentest/default.nix b/pkgs/applications/graphics/screentest/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "TobiX";
> +    repo = "screentest";
> +    rev = "780e6cbbbbd6ba93e246e7747fe593b40c4e2747";
> +    hash = "sha256-TJ47c77vQ/aRBJ2uEiFLuAR4dd4CMEo+iAAx0HCFbmA=";
> +  };
> +
> +  preConfigure = "./autogen.sh";

awesome, i've got several autoconf based packages, dunno how i missed that that is an option
thanks!
