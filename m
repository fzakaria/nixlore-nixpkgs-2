From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config: refactor and simplification
Date: Sun, 21 Feb 2021 21:37:05 +0000
Message-ID: <113713.rc579869524@nixpkgs.nixlore.dev>
In-Reply-To: <113713.rc579420839@nixpkgs.nixlore.dev>
References: <113713@nixpkgs.nixlore.dev> <113713.rc579420839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113713#discussion_r579869524
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
> @@ -6,38 +6,33 @@
> [...]
> +      fusePackages
> +      sourceHanPackages
> +      atomPackages
> +      steamPackages
> +      ut2004Packages
> +      zeroadPackages
> +    ;
> +      # inherit (emacs) pkgs;

Yes, you're right. We also need to set it on the `emacs26`/`emacs27` attributes.
It's not as clean as I'd like it either but I think it's OK as a stop gap, and it's only these two sets for now.
