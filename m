From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Wed, 01 Feb 2023 21:55:46 +0000
Message-ID: <206559.rc1093772498@nixpkgs.nixlore.dev>
In-Reply-To: <206559.patch.f0db4f165e12@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev> <206559.patch.f0db4f165e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#discussion_r1093772498
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/musescore.nix b/nixos/tests/musescore.nix
> @@ -2,13 +2,15 @@ import ./make-test-python.nix ({ pkgs, ...} :
> [...]
> +
> +    [project]
> +    preferredScoreCreationMode=1
>  
>      [ui]
> -    application\startup\showTours=false
> -    application\startup\showStartCenter=false
> +    skippedVersion=4.0.1

This is no longer necessary since you updated the version to 4.0.1. I added this since at the time your branch was 4.0.0, so I had to skip the update prompt for the CI.
