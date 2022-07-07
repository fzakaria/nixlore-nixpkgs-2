From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add derivation for ocs-url
Date: Thu, 07 Jul 2022 22:32:13 +0000
Message-ID: <180348.rc916327009@nixpkgs.nixlore.dev>
In-Reply-To: <180348.rc916269021@nixpkgs.nixlore.dev>
References: <180348@nixpkgs.nixlore.dev> <180348.rc916269021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180348#discussion_r916327009
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ocs-url/default.nix b/pkgs/tools/misc/ocs-url/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    })
> +
> +    (fetchgit {
> +      url = "https://github.com/akiraohgaki/qtil";
> +      rev = "refs/tags/v0.4.0";
> +      sha256 = "XRSp0F7ggfkof1RNAnQU3+O9DcXDy81VR7NakITOXrw=";
> +    })
> +  ];

@trofi Yes, it looks like `qtil` is the personal utility library of a major contributor. In the main repo they don't even have it as a submodule, but as a janky pre-configure script that pulls it from their personal Github. As this doesn't seem to be a widely used or recognized library, I dont see the need to make it a seperate derivation
