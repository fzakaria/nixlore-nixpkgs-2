From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doas: refactor config generation
Date: Fri, 17 Mar 2023 14:24:29 +0000
Message-ID: <221632.rc1140305009@nixpkgs.nixlore.dev>
In-Reply-To: <221632.rc1140283777@nixpkgs.nixlore.dev>
References: <221632@nixpkgs.nixlore.dev> <221632.rc1140283777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221632#discussion_r1140305009
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -266,14 +266,14 @@ in
> [...]
> -            # "root" is allowed to do anything.
> -            permit nopass keepenv root
> -
>              # extraRules
>              ${concatStringsSep "\n" (lists.flatten (map mkRule cfg.extraRules))}
>  
>              # extraConfig
>              ${cfg.extraConfig}

Done.
