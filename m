From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptermd: init
Date: Mon, 15 Feb 2021 18:30:26 +0000
Message-ID: <112682.rc576367570@nixpkgs.nixlore.dev>
In-Reply-To: <112682.patch.18ffb9690cec@nixpkgs.nixlore.dev>
References: <112682@nixpkgs.nixlore.dev> <112682.patch.18ffb9690cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112682#discussion_r576367570
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/uptermd.nix b/nixos/modules/services/networking/uptermd.nix
> @@ -0,0 +1,83 @@
> [...]
> +  options = {
> +    services.uptermd = {
> +      enable = mkEnableOption "uptermd";
> +
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to open the firewall for the port in <option>services.uptermd.port</option>.";

Why is this the only single-line description in this file? Consider making it a multi-line string using `''` like you did with the others. Not really important but makes the file more consistent.
