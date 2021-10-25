From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: init
Date: Mon, 25 Oct 2021 20:10:44 +0000
Message-ID: <141649.rc735924711@nixpkgs.nixlore.dev>
In-Reply-To: <141649.rc735194728@nixpkgs.nixlore.dev>
References: <141649@nixpkgs.nixlore.dev> <141649.rc735194728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141649#discussion_r735924711
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
> @@ -0,0 +1,68 @@
> [...]
> +with lib;
> +
> +{
> +  options = {
> +    services.xmrig = {
> +      enable = mkEnableOption "XMRig Mining Software";
> +
> +      package = mkOption {

Are you talking about the `package` option?
