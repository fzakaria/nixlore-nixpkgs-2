From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbpfan: refactor
Date: Sat, 19 Feb 2022 13:29:37 +0000
Message-ID: <157259.rc810491184@nixpkgs.nixlore.dev>
In-Reply-To: <157259.rc810159475@nixpkgs.nixlore.dev>
References: <157259@nixpkgs.nixlore.dev> <157259.rc810159475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157259#discussion_r810491184
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mbpfan.nix b/nixos/modules/services/misc/mbpfan.nix
> @@ -36,29 +36,35 @@ in {
>          freeformType = settingsFormat.type;
>  
>          options.general.min_fan1_speed = mkOption {
> -          type = types.int;
> +          type = types.nullOr types.int;

Thanks!
