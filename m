From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis service: Listen on localhost by default
Date: Sun, 11 Oct 2020 01:24:34 +0000
Message-ID: <100195.rc502851652@nixpkgs.nixlore.dev>
In-Reply-To: <100195.patch.169ab0b89f12@nixpkgs.nixlore.dev>
References: <100195@nixpkgs.nixlore.dev> <100195.patch.169ab0b89f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100195#discussion_r502851652
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -87,9 +87,12 @@ in
>  
>        bind = mkOption {
>          type = with types; nullOr str;
> -        default = null; # All interfaces
> -        description = "The IP interface to bind to.";
> -        example = "127.0.0.1";
> +        default = "127.0.0.1"; # All interfaces

That comments looks wrong now.
