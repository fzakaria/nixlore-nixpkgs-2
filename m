From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seeks: remove, upstream unmaintained
Date: Mon, 22 Jun 2020 11:28:15 +0000
Message-ID: <91256.rc443492727@nixpkgs.nixlore.dev>
In-Reply-To: <91256.patch.2e0542ebacb2@nixpkgs.nixlore.dev>
References: <91256@nixpkgs.nixlore.dev> <91256.patch.2e0542ebacb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91256#discussion_r443492727
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -61,6 +61,8 @@ with lib;
>        to handle FIDO security tokens, so this isn't necessary anymore.
>      '')
>  
> +    (mkRemovedOptionModule [ "services" "seeks" ] "The seeks module has been removed")

this is going to read redundantly to the end user https://github.com/NixOS/nixpkgs/blob/master/lib/modules.nix#L644, this should be a replacement instruction. Which should be that there is none.
(btw, I doubt anyone is using this is any kind of production because how abandoned it is, but for the sake of practice we should still do it)
