From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pdns-recursor: use upstream systemd unit
Date: Sat, 17 Oct 2020 23:10:18 +0000
Message-ID: <100892.rc506993673@nixpkgs.nixlore.dev>
In-Reply-To: <100892.patch.6c39180b3784@nixpkgs.nixlore.dev>
References: <100892@nixpkgs.nixlore.dev> <100892.patch.6c39180b3784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100892#discussion_r506993673
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
> @@ -172,46 +169,26 @@ in {
>        dnssec           = cfg.dnssecValidation;
>        serve-rfc1918    = cfg.serveRFC1918;
>        lua-config-file  = pkgs.writeText "recursor.lua" cfg.luaConfig;
> -

Is there a reason for this change? I dont particularly like adding options to the command line.
