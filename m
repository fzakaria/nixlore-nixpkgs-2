From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seeks: remove, upstream unmaintained
Date: Mon, 22 Jun 2020 11:43:43 +0000
Message-ID: <91256.rc443499704@nixpkgs.nixlore.dev>
In-Reply-To: <91256.rc443492727@nixpkgs.nixlore.dev>
References: <91256@nixpkgs.nixlore.dev> <91256.rc443492727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91256#discussion_r443499704
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -61,6 +61,8 @@ with lib;
>        to handle FIDO security tokens, so this isn't necessary anymore.
>      '')
>  
> +    (mkRemovedOptionModule [ "services" "seeks" ] "The seeks module has been removed")

Addressed in 2e0542ebacb2b8cb938d848ab743ca9df702f56e
