From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pdns-recursor: use upstream systemd unit
Date: Sat, 17 Oct 2020 23:05:03 +0000
Message-ID: <100892.rc506993324@nixpkgs.nixlore.dev>
In-Reply-To: <100892.rc506993075@nixpkgs.nixlore.dev>
References: <100892@nixpkgs.nixlore.dev> <100892.rc506993075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100892#discussion_r506993324
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
> @@ -21,7 +18,7 @@ let
>      else if builtins.isList val then (concatMapStringsSep "," serialize val)
>      else "";
>  
> -  configFile = pkgs.writeText "recursor.conf"
> +  configDir = pkgs.writeTextDir "recursor.conf"

I only recently learned of it from the `powerdns` module :smile:
