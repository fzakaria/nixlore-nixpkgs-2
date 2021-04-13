From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosOptionsDoc: add markdown formatting
Date: Tue, 13 Apr 2021 06:34:05 +0000
Message-ID: <119277.rc612165698@nixpkgs.nixlore.dev>
In-Reply-To: <119277.patch.d12aba540657@nixpkgs.nixlore.dev>
References: <119277@nixpkgs.nixlore.dev> <119277.patch.d12aba540657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119277#discussion_r612165698
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -126,11 +126,37 @@ let
> [...]
> +  '';
> +
>  in {
>    inherit optionsNix;
> 
>    optionsAsciiDoc = lib.concatStringsSep "\n" (lib.mapAttrsToList singleAsciiDoc optionsNix);
> 
> +  optionsMdDoc = lib.concatStringsSep "\n" (lib.mapAttrsToList singleMdDoc optionsNix);

MD should be capital as it's an abbreviation
