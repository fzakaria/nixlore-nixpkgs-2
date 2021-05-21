From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solanum: init
Date: Fri, 21 May 2021 14:26:40 +0000
Message-ID: <123828.rc636963262@nixpkgs.nixlore.dev>
In-Reply-To: <123828.rc636845683@nixpkgs.nixlore.dev>
References: <123828@nixpkgs.nixlore.dev> <123828.rc636845683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123828#discussion_r636963262
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/solanum.nix b/nixos/modules/services/networking/solanum.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  options = {
> +
> +    services.solanum = {
> +
> +      enable = mkEnableOption "Solanum IRC daemon";
> +
> +      config = mkOption {

yeah, when we have a formatter we can a settings options. But for right now, just a config should be enough to start.
