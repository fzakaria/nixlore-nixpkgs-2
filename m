From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jupyter: add env kernel option
Date: Fri, 14 Oct 2022 19:36:24 +0000
Message-ID: <118036.rc996078113@nixpkgs.nixlore.dev>
In-Reply-To: <118036.rc995981994@nixpkgs.nixlore.dev>
References: <118036@nixpkgs.nixlore.dev> <118036.rc995981994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118036#discussion_r996078113
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter/kernel-options.nix b/nixos/modules/services/development/jupyter/kernel-options.nix
> @@ -1,11 +1,13 @@
> [...]
>  
>  with lib;
>  
>  {
>    options = {
>  
> +    freeformType = (pkgs.formats.json { }).type;
> +

Thanks, that worked! :+1:
