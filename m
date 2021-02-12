From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptermd: init
Date: Fri, 12 Feb 2021 03:39:47 +0000
Message-ID: <112682.rc574972789@nixpkgs.nixlore.dev>
In-Reply-To: <112682.patch.18ffb9690cec@nixpkgs.nixlore.dev>
References: <112682@nixpkgs.nixlore.dev> <112682.patch.18ffb9690cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112682#discussion_r574972789
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/uptermd.nix b/nixos/modules/services/networking/uptermd.nix
> @@ -0,0 +1,81 @@
> [...]
> +  cfg = config.services.uptermd;
> +in
> +{
> +  options = {
> +    services.uptermd = {
> +      enable = mkEnableOption "uptermd";
> +
> +      openPorts = mkOption {

Every other module calls this `openFirewall`.
