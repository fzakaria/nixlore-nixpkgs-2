From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] better lxd support
Date: Wed, 28 Apr 2021 06:15:29 +0000
Message-ID: <120965.rc621845048@nixpkgs.nixlore.dev>
In-Reply-To: <120965.patch.1c31f8db6ae8@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev> <120965.patch.1c31f8db6ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965#discussion_r621845048
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
> @@ -1,26 +1,137 @@
> [...]
>    ];
>  
> -  # Allow the user to login as root without password.
> -  users.users.root.initialHashedPassword = mkOverride 150 "";
> +  options = {
> +    virtualisation.lxc = {
> +      templates = mkOption {
> +        description = "Templates for LXD";

Could you provide an example value? And a link to relevant LXD docs if those exist?
