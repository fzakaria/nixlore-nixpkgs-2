From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/fhsenv: reorder and fix VK_ICD_FILENAMES
Date: Thu, 19 Aug 2021 23:23:47 +0000
Message-ID: <126435.rc692554307@nixpkgs.nixlore.dev>
In-Reply-To: <126435.rc691844968@nixpkgs.nixlore.dev>
References: <126435@nixpkgs.nixlore.dev> <126435.rc691844968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126435#discussion_r692554307
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -44,7 +44,14 @@ in {
>  
>      hardware.steam-hardware.enable = true;
>  
> -    environment.systemPackages = [ steam steam.run ];
> +    environment.systemPackages = [

most of the icd files come from the `mesa.drivers` package except for the nvidia files which i have no clue where they're _supposed_ to come from.
