From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add lotide, hitide and service definitions for both
Date: Fri, 25 Dec 2020 11:55:18 +0000
Message-ID: <107505.rc548862689@nixpkgs.nixlore.dev>
In-Reply-To: <107505.rc548538493@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev> <107505.rc548538493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505#discussion_r548862689
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hitide.nix b/nixos/modules/services/web-apps/hitide.nix
> @@ -0,0 +1,53 @@
> [...]
> +let
> +  cfg = config.services.hitide;
> +in
> +{
> +  options.services.hitide = {
> +    enable = mkEnableOption "the hitide service";
> +
> +    package = mkOption {

Sure, it is fine to keep... but it sounds like what you really want is an overlay 🤔
