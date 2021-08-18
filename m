From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dmd D compiler update
Date: Wed, 18 Aug 2021 18:39:33 +0000
Message-ID: <127932.rc691511846@nixpkgs.nixlore.dev>
In-Reply-To: <127932.rc681925798@nixpkgs.nixlore.dev>
References: <127932@nixpkgs.nixlore.dev> <127932.rc681925798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127932#discussion_r691511846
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

I still think long-term-support versions would be worth it. But package maintainer is the best one to decide so I'm closing this unless Lionello wants to continue the discussion.

I'll resubmit 2.097.2 later as just a simple version bump, along with improvements SuperSandro2000 suggested.
