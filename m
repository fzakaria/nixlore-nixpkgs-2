From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge: 2.3.0 -> 3.0.18
Date: Fri, 24 Feb 2023 15:47:38 +0000
Message-ID: <218025.rc1117216156@nixpkgs.nixlore.dev>
In-Reply-To: <218025.patch.47782b16c502@nixpkgs.nixlore.dev>
References: <218025@nixpkgs.nixlore.dev> <218025.patch.47782b16c502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218025#discussion_r1117216156
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -2,44 +2,50 @@
> [...]
> +    sha256 = "sha256-0gQnMhjwW2NEJwafqndStQ33dIu82lW6ntXFRCpbmm4=";
>    };
>  
> -  vendorSha256 = "sha256-dhrn6xQ0IJzBYeO6ko2PUCO+idopC2An0ylqCnx5jKg=";
> +  vendorSha256 = "sha256-lHMcVcaoBwjE2ikEZPeZexC5XvhkAtvHnDci7UAa4vg=";
>  
>    nativeBuildInputs = [ pkg-config ];
> -

Why remove the blank line?
