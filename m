From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: add dependency for xdg-open
Date: Thu, 13 Jul 2023 11:57:20 +0000
Message-ID: <237994.rc1262452648@nixpkgs.nixlore.dev>
In-Reply-To: <237994.patch.57071b60fee6@nixpkgs.nixlore.dev>
References: <237994@nixpkgs.nixlore.dev> <237994.patch.57071b60fee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237994#discussion_r1262452648
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -4,7 +4,7 @@ with lib;
>  
>  let
>  
> -  inherit (pkgs) cups cups-pk-helper cups-filters;
> +  inherit (pkgs) cups cups-pk-helper cups-filters xdg-open;

`xdg-open` is in `pkgs.xdg-utils`. See also `nix-locate`, that tool should help to answer those questions.
