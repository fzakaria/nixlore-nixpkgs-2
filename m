From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dmd D compiler update
Date: Tue, 03 Aug 2021 16:36:43 +0000
Message-ID: <127932.rc681925798@nixpkgs.nixlore.dev>
In-Reply-To: <127932.patch.07bd04971df2@nixpkgs.nixlore.dev>
References: <127932@nixpkgs.nixlore.dev> <127932.patch.07bd04971df2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127932#discussion_r681925798
X-GitHub-Login: veprbl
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

Do we really need and plan to support all these versions?
