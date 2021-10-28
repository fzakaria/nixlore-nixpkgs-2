From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: init
Date: Thu, 28 Oct 2021 17:46:31 +0000
Message-ID: <142891.rc738619159@nixpkgs.nixlore.dev>
In-Reply-To: <142891.rc738340826@nixpkgs.nixlore.dev>
References: <142891@nixpkgs.nixlore.dev> <142891.rc738340826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142891#discussion_r738619159
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
> @@ -0,0 +1,71 @@
> [...]
> +  options = {
> +    services.xmrig = {
> +      enable = mkEnableOption "XMRig Mining Software";
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.xmrig;
> +        example = literalExpression "pkgs.xmrig-mo";

I put it there as an example of another package you can use. Should I change it?
