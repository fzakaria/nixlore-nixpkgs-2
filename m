From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.lamdera: init at 1.0.1
Date: Tue, 30 Aug 2022 00:28:09 +0000
Message-ID: <188783.rc957899438@nixpkgs.nixlore.dev>
In-Reply-To: <188783.rc957898531@nixpkgs.nixlore.dev>
References: <188783@nixpkgs.nixlore.dev> <188783.rc957898531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188783#discussion_r957899438
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/lamdera.nix b/pkgs/development/compilers/elm/packages/lamdera.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  buildInputs = [
> +    gmp5
> +    ncurses5
> +    zlib
> +  ];
> +
> +  sourceRoot = ".";

I have tested it without this and as I thought: it still builds.
