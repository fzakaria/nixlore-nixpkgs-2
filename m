From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Mon, 22 Feb 2021 21:33:09 +0000
Message-ID: <113244.rc580606189@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc580341107@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc580341107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r580606189
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -56,6 +67,13 @@ in
>        '';
>      };
>  
> +    hostName = mkOption {
> +      type = types.str;
> +      description = ''

adding a default based on config.networking...
