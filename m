From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/resolvconf: allow different implementations
Date: Tue, 29 Mar 2022 20:54:25 +0000
Message-ID: <166308.rc837902684@nixpkgs.nixlore.dev>
In-Reply-To: <166308.rc837890466@nixpkgs.nixlore.dev>
References: <166308@nixpkgs.nixlore.dev> <166308.rc837890466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166308#discussion_r837902684
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/resolvconf.nix b/nixos/modules/config/resolvconf.nix
> @@ -54,6 +54,14 @@ in
>          '';
>        };
>  
> +      package = mkOption {
> +        type = types.package;
> +        internal = true;

Well, I think my intention was that users shouldn't see this in the manual and think they have to set it. Maybe just say that in the description?
