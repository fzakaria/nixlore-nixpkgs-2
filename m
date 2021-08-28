From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conftest: fix tests
Date: Sat, 28 Aug 2021 12:56:59 +0000
Message-ID: <135912.rc697866837@nixpkgs.nixlore.dev>
In-Reply-To: <135912.rc697759140@nixpkgs.nixlore.dev>
References: <135912@nixpkgs.nixlore.dev> <135912.rc697759140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135912#discussion_r697866837
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/conftest/default.nix b/pkgs/development/tools/conftest/default.nix
> @@ -13,16 +13,24 @@ buildGoModule rec {
> [...]
> -
>    ldflags = [
>      "-s"
>      "-w"
>      "-X github.com/open-policy-agent/conftest/internal/commands.version=${version}"
>    ];
>  
> +  HOME = "$TMPDIR";

Have you been able to make it work that way? If yes, let me know what you did because I wasn't so far able to.
