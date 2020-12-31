From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: add openFirewall option
Date: Thu, 31 Dec 2020 13:45:36 +0000
Message-ID: <107969.rc550486426@nixpkgs.nixlore.dev>
In-Reply-To: <107969.rc550477958@nixpkgs.nixlore.dev>
References: <107969@nixpkgs.nixlore.dev> <107969.rc550477958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107969#discussion_r550486426
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -29,6 +29,14 @@ in
> [...]
>          description = "Group under which jellyfin runs.";
>        };
> +
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Open ports in the firewall for the media server.

I didn't realise you could set them there.  Updated.  Thanks
