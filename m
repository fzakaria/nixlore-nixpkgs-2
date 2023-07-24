From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 21:41:24 +0000
Message-ID: <244941.rc1272787152@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1272679075@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1272679075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272787152
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1,1001 +1,254 @@
> [...]
>    # versionAtLeast statement remains set to 21.03 for backwards compatibility.
>    # See https://github.com/NixOS/nixpkgs/pull/108899 and
>    # https://github.com/NixOS/rfcs/blob/master/rfcs/0080-nixos-release-schedule.md.
> -  name = if versionAtLeast config.system.stateVersion "21.03"
> +  name =
> +    if versionAtLeast config.system.stateVersion "21.03"
>      then "hedgedoc"
>      else "codimd";

I've updated this, but I'm leaving it open out of curiosity
