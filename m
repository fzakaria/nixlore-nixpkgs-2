From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-facebook: fixes
Date: Fri, 05 Aug 2022 23:49:52 +0000
Message-ID: <185280.rc939449261@nixpkgs.nixlore.dev>
In-Reply-To: <185280.rc939430588@nixpkgs.nixlore.dev>
References: <185280@nixpkgs.nixlore.dev> <185280.rc939430588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185280#discussion_r939449261
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-facebook.nix b/nixos/modules/services/matrix/mautrix-facebook.nix
> @@ -116,6 +122,8 @@ in {
>    };
>  
>    config = mkIf cfg.enable {
> +    users.groups.mautrix-facebook = {};
> +
>      users.users.mautrix-facebook = {
>        group = "mautrix-facebook";

I think it works anyways, just emits a warning. So this basically squashes the warning.
