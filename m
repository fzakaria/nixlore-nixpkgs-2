From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.dagger-io: init at 0.6.1
Date: Fri, 07 Jul 2023 01:04:24 +0000
Message-ID: <236916.rc1255081528@nixpkgs.nixlore.dev>
In-Reply-To: <236916.rc1246191080@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev> <236916.rc1246191080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916#discussion_r1255081528
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  src = fetchFromGitHub
> +    {
> +      owner = "dagger";
> +      repo = "dagger";
> +      rev = version;
> +      sha256 = "sha256-9QQ6aDCkTWNq5KOSGF6FH6UQrOYa51ctW3CMcGrCJAQ=";
> +    } + "/sdk/python";

Sure. What about the [unpackPhase section of the nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#ssec-unpack-phase)?
Examples can be found by running `grep sourceRoot pkgs/development/python-modules/*/*.nix`.
