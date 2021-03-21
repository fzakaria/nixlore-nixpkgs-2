From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-systemmonitor: init at 5.21.1
Date: Sun, 21 Mar 2021 14:11:10 +0000
Message-ID: <117104.rc598285757@nixpkgs.nixlore.dev>
In-Reply-To: <117104.patch.274e162f3505@nixpkgs.nixlore.dev>
References: <117104@nixpkgs.nixlore.dev> <117104.patch.274e162f3505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117104#discussion_r598285757
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -942,13 +942,29 @@ mapAliases ({
> [...]
> +    milou
> +    oxygen
> +    plasma-browser-integration
> +    plasma-desktop
> +    plasma-integration
> +    plasma-nm
> +    plasma-pa
> +    plasma-systemmonitor

I'm confused on how `aliases.nix` is being used here. We don't really use this file for convenience, which I think is what's being done here. That's better suited to `all-packages.nix`. But correct me if I'm wrong
