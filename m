From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Thu, 26 Nov 2020 12:45:07 +0000
Message-ID: <89572.rc531004801@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc528356008@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc528356008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r531004801
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -211,9 +281,29 @@ in
>          RestrictNamespaces = true;
>          LockPersonality = true;
>          RestrictSUIDSGID = true;
> +
> +        Restart = "always";

I'll have to look at this in detail. We should ship with a configuration that doesn't require daemons to restart during normal startup..
