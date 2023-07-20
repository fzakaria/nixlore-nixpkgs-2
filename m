From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/evdevremapkeys: init
Date: Thu, 20 Jul 2023 03:07:06 +0000
Message-ID: <215247.rc1268880034@nixpkgs.nixlore.dev>
In-Reply-To: <215247.rc1265937494@nixpkgs.nixlore.dev>
References: <215247@nixpkgs.nixlore.dev> <215247.rc1265937494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215247#discussion_r1268880034
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/evdevremapkeys.nix b/nixos/modules/services/misc/evdevremapkeys.nix
> @@ -0,0 +1,58 @@
> [...]
> +let cfg = config.services.evdevremapkeys;
> +
> +in
> +{
> +  options.services.evdevremapkeys = {
> +    enable = mkEnableOption (lib.mdDoc ''evdevremapkeys'');
> +
> +    config = mkOption {

Thanks!
