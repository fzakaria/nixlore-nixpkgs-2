From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/mattermost: add secretFile option for declarative configs
Date: Mon, 02 Aug 2021 10:53:15 +0000
Message-ID: <117046.rc680871991@nixpkgs.nixlore.dev>
In-Reply-To: <117046.rc673605140@nixpkgs.nixlore.dev>
References: <117046@nixpkgs.nixlore.dev> <117046.rc673605140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117046#discussion_r680871991
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -85,6 +85,26 @@ in
> [...]
> 
> +      secretFile = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        description = ''
> +          Path to a json file containing secret config values which should
> +          not be written into the Nix store. If it is not null (the default)
> +          and <xref linked="services.mattermost.mutableConfig">mutableConfig</xref>

added these, thanks!
