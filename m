From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dmd D compiler update
Date: Tue, 10 Aug 2021 22:55:38 +0000
Message-ID: <127932.rc686374146@nixpkgs.nixlore.dev>
In-Reply-To: <127932.rc681925798@nixpkgs.nixlore.dev>
References: <127932@nixpkgs.nixlore.dev> <127932.rc681925798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127932#discussion_r686374146
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4066,7 +4066,19 @@ in
> [...]
> +  dmd_2_95 = callPackage ../development/compilers/dmd
> +  { version = "2.095.1";
> +    inherit (darwin.apple_sdk.frameworks) Foundation;
> +  };
> +  dmd_2_96 = callPackage ../development/compilers/dmd
> +  { version = "2.096.1";
> +    inherit (darwin.apple_sdk.frameworks) Foundation;
> +  };

I think that every four versions, plus the latest stable, is a good frequency canditate. I changed the versions to 2.092.1, 2.096.1 and 2.097.2.

I would be happy to have 2.088 and 2.084 too but perhaps another day.
