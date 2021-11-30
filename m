From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: Refactor eclipse plugin support to leverage p2
Date: Tue, 30 Nov 2021 11:39:04 +0000
Message-ID: <148006.rc759193850@nixpkgs.nixlore.dev>
In-Reply-To: <148006.patch.c086874451e9@nixpkgs.nixlore.dev>
References: <148006@nixpkgs.nixlore.dev> <148006.patch.c086874451e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148006#discussion_r759193850
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -223,6 +273,19 @@ rec {
> [...]
> +    installableUnits = [
> +      { id = "bndtools.main.feature.feature.group"; version = version; }
> +      { id = "bndtools.m2e.feature.feature.group"; version = version; }
> +      { id = "bndtools.pde.feature.feature.group"; version = version; }
> +    ];
> +    hash = "sha256:163l714zgx2r5yn19m8jsc9jb9rkhq6215n0ml52fiymkkxcfc8k";
> +  };
> +

This is added as an example of using the new system as intended, and also as a sanity check since it was the original motivating example which didn't work with the previous system.
