From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taco: init at 02-08-2022_unstable
Date: Fri, 26 May 2023 11:17:45 +0000
Message-ID: <233834.rc1206626369@nixpkgs.nixlore.dev>
In-Reply-To: <233834.rc1206610515@nixpkgs.nixlore.dev>
References: <233834@nixpkgs.nixlore.dev> <233834.rc1206610515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233834#discussion_r1206626369
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/taco/default.nix b/pkgs/development/libraries/taco/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    hash = "sha256-PnBocyRLiLALuVS3Gkt/yJeslCMKyK4zdsBI8BFaTSg=";
> +  };
> +
> +  # Remove test cases from cmake build as they violate modern C++ expectations
> +  patches = [ ./taco.patch ];
> +
> +  nativeBuildInputs = [ cmake ];
> +

I've added it.
