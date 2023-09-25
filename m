From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nufmt: init at 0.1.0
Date: Mon, 25 Sep 2023 18:50:01 +0000
Message-ID: <257297.rc1336271517@nixpkgs.nixlore.dev>
In-Reply-To: <257297.rc1336267895@nixpkgs.nixlore.dev>
References: <257297@nixpkgs.nixlore.dev> <257297.rc1336267895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257297#discussion_r1336271517
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nufmt/default.nix b/pkgs/development/tools/nufmt/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "nushell";
> +    repo = "nufmt";
> +    rev = "796ee834c1e31ead4c5479bf2827a4339c5d61d1";
> +    hash = "sha256-BwKLl8eMCrqVt9PA5SHAXxu3ypP2ePcSuljKL+wSkvw=";
> +  };
> +
> +  cargoSha256 = "sha256-JL1Ot2ldvieRM/SNLCC2YZ5b2hD98GXp+H4T/OFuKfk=";

Oh, i changed to use pname without thinking it would affect the hash, silly me
