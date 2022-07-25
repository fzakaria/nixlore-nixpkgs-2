From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: invariant option conversions to MD
Date: Mon, 25 Jul 2022 16:41:23 +0000
Message-ID: <182685.rc929089841@nixpkgs.nixlore.dev>
In-Reply-To: <182685.patch.8a79dfd94a77@nixpkgs.nixlore.dev>
References: <182685@nixpkgs.nixlore.dev> <182685.patch.8a79dfd94a77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182685#discussion_r929089841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/locale.nix b/nixos/modules/config/locale.nix
> @@ -44,28 +43,28 @@ in
> 
>        latitude = mkOption {
>          type = types.float;
> -        description = ''
> +        description = lib.mdDoc ''
>            Your current latitude, between
> -          <literal>-90.0</literal> and <literal>90.0</literal>. Must be provided
> +          `-90.0` and `90.0`. Must be provided

I really like that change.
